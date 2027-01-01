package com.example.linette

import android.Manifest
import android.annotation.SuppressLint
import android.content.Context
import android.content.Intent
import android.content.pm.PackageManager
import android.location.LocationManager
import android.net.ConnectivityManager
import android.net.LinkProperties
import android.net.Network
import android.net.wifi.WifiManager
import android.os.Build
import android.os.Handler
import android.os.Looper
import android.provider.Settings
import android.telephony.PhoneStateListener
import android.telephony.TelephonyCallback
import android.telephony.TelephonyDisplayInfo
import android.telephony.TelephonyManager
import androidx.core.app.ActivityCompat
import androidx.core.content.ContextCompat
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import java.net.Inet4Address
import java.net.Inet6Address
import java.net.NetworkInterface
import java.util.concurrent.Executors
import java.util.concurrent.TimeUnit
import java.util.concurrent.atomic.AtomicBoolean



class MainActivity : FlutterActivity () {

    private val channelName = "linette/network"
    private val wifiPermissionRequestCode = 4711

    private var pendingWifiPermissionResult: MethodChannel.Result? = null


    private val phonePermissionRequestCode = 4712

    private var pendingPhonePermissionResult: MethodChannel.Result? = null

    private var telephonyCallback: Any? = null
    private var phoneStateListener: Any? = null

    private var cachedNetworkType: Int? = null
    private var cachedOverrideType: Int? = null


    private val probeExecutor = Executors.newSingleThreadExecutor ()
    private val mainHandler = Handler (Looper.getMainLooper ())
    private val probeRunning = AtomicBoolean (false)


    override fun configureFlutterEngine (flutterEngine: FlutterEngine) {

        super.configureFlutterEngine (flutterEngine)


        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, channelName).setMethodCallHandler{call, result ->

            when (call.method) {

                "getLinkProperties" -> {

                    try {

                        result.success (readLinkProperties (call.argument <String> ("interfaceName")))

                    }

                    catch (error: Exception) {

                        result.error ("link_properties_failed", error.message, null)

                    }

                }

                "getWifiInfo" -> {

                    try {

                        result.success (readWifiInfo ())

                    }

                    catch (error: Exception) {

                        result.error ("wifi_info_failed", error.message, null)

                    }

                }

                "requestWifiPermission" -> {

                    requestWifiPermission (result)

                }

                "openLocationSettings" -> {

                    try {

                        startActivity (Intent (Settings.ACTION_LOCATION_SOURCE_SETTINGS))


                        result.success (true)

                    }

                    catch (error: Exception) {

                        result.success (false)

                    }

                }

                "getTelephonyInfo" -> {

                    try {

                        result.success (readTelephonyInfo ())

                    }

                    catch (error: Exception) {

                        result.error ("telephony_info_failed", error.message, null)

                    }

                }

                "requestPhonePermission" -> {

                    requestPhonePermission (result)

                }

                "getNetworkQuality" -> {

                    val hosts = call.argument <List <String>> ("hosts") ?: listOf ("8.8.8.8", "1.1.1.1")
                    val count = call.argument <Int> ("count") ?: 4
                    val timeout = call.argument <Int> ("timeout") ?: 1


                    if (!probeRunning.compareAndSet (false, true)) {

                        result.success (mapOf <String, Any?> ("busy" to true))


                        return@setMethodCallHandler

                    }


                    probeExecutor.execute {

                        val values = try {

                            probeNetworkQuality (hosts, count, timeout)

                        }

                        catch (error: Exception) {

                            mapOf <String, Any?> ()

                        }


                        probeRunning.set (false)


                        mainHandler.post {

                            result.success (values)

                        }

                    }

                }

                else -> result.notImplemented ()

            }

        }

    }


    private fun requestWifiPermission (result: MethodChannel.Result) {

        val permission = Manifest.permission.ACCESS_FINE_LOCATION


        if (ContextCompat.checkSelfPermission (this, permission) == PackageManager.PERMISSION_GRANTED) {

            result.success (true)


            return

        }


        if (pendingWifiPermissionResult != null) {

            result.success (false)


            return

        }


        pendingWifiPermissionResult = result


        ActivityCompat.requestPermissions (this, arrayOf (permission), wifiPermissionRequestCode)

    }


    override fun onRequestPermissionsResult (requestCode: Int, permissions: Array <out String>, grantResults: IntArray) {

        val granted = (grantResults.isNotEmpty () && (grantResults [0] == PackageManager.PERMISSION_GRANTED))


        when (requestCode) {

            wifiPermissionRequestCode -> {

                pendingWifiPermissionResult?.success (granted)

                pendingWifiPermissionResult = null


                return

            }

            phonePermissionRequestCode -> {

                pendingPhonePermissionResult?.success (granted)

                pendingPhonePermissionResult = null


                return

            }

        }


        super.onRequestPermissionsResult (requestCode, permissions, grantResults)

    }


    @Suppress ("DEPRECATION")
    private fun readWifiInfo (): Map <String, Any?> {

        val values = mutableMapOf <String, Any?> ()


        val granted = (ContextCompat.checkSelfPermission (this, Manifest.permission.ACCESS_FINE_LOCATION) == PackageManager.PERMISSION_GRANTED)


        values ["permissionGranted"] = granted
        values ["locationEnabled"] = isLocationEnabled ()


        if (!granted) {

            return values

        }


        val manager = applicationContext.getSystemService (Context.WIFI_SERVICE) as WifiManager


        if (!manager.isWifiEnabled) {

            return values

        }


        val info = manager.connectionInfo ?: return values


        var ssid: String? = info.ssid?.trim ('"')


        if (ssid.isNullOrEmpty () || (ssid == "<unknown ssid>") || (ssid == "0x")) {

            ssid = null

        }


        values ["ssid"] = ssid


        var bssid: String? = info.bssid


        if (bssid.isNullOrEmpty () || (bssid == "02:00:00:00:00:00")) {

            bssid = null

        }


        values ["bssid"] = bssid


        if (info.frequency > 0) {

            values ["frequency"] = info.frequency

        }


        if ((info.rssi < 0) && (info.rssi > -127)) {

            values ["rssi"] = info.rssi

        }


        if (info.linkSpeed > 0) {

            values ["linkSpeed"] = info.linkSpeed

        }


        return values

    }


    private fun isLocationEnabled (): Boolean {

        val manager = getSystemService (Context.LOCATION_SERVICE) as LocationManager


        return if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.P) {

            manager.isLocationEnabled

        }

        else {

            (manager.isProviderEnabled (LocationManager.GPS_PROVIDER) || manager.isProviderEnabled (LocationManager.NETWORK_PROVIDER))

        }

    }


    @Suppress ("DEPRECATION")
    private fun readLinkProperties (interfaceName: String?): Map <String, Any?> {

        val manager = getSystemService (Context.CONNECTIVITY_SERVICE) as ConnectivityManager

        val values = mutableMapOf <String, Any?> ()


        var proxyHost: String? = null

        var proxyPort: Int? = null


        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.M) {

            val proxy = manager.defaultProxy


            if ((proxy != null) && !proxy.host.isNullOrEmpty ()) {

                proxyHost = proxy.host

                proxyPort = proxy.port

            }

        }


        if (proxyHost.isNullOrEmpty ()) {

            val host = System.getProperty ("http.proxyHost")


            if (!host.isNullOrEmpty ()) {

                proxyHost = host

                proxyPort = System.getProperty("http.proxyPort")?.toIntOrNull()

            }

        }


        values ["proxyHost"] = proxyHost
        values ["proxyPort"] = proxyPort


        var properties: LinkProperties? = null


        if (!interfaceName.isNullOrEmpty ()) {

            for (network in manager.allNetworks) {

                val candidate = manager.getLinkProperties (network) ?: continue


                if (candidate.interfaceName == interfaceName) {

                    properties = candidate


                    break

                }

            }

        }


        if (properties == null) {

            val active: Network? = manager.activeNetwork


            properties = active?.let {

                manager.getLinkProperties (it)

            }

        }


        if (properties == null) {

            return values

        }


        val name = properties.interfaceName ?: interfaceName

        values ["interfaceName"] = name


        val linkAddress = properties.linkAddresses.firstOrNull {

            val address = it.address


            address is Inet4Address && !address.isLoopbackAddress && !address.isLinkLocalAddress

        }


        if (linkAddress != null) {

            values ["ipv4PrefixLength"] = linkAddress.prefixLength

            values ["subnetMask"] = prefixToMask (linkAddress.prefixLength)

        }


        values ["gatewayIPv4"] = properties.routes.firstOrNull {

            it.hasGateway () && it.gateway is Inet4Address && (it.gateway?.isAnyLocalAddress == false)

        }?.gateway?.hostAddress


        values ["gatewayIPv6"] = properties.routes.firstOrNull {

            it.hasGateway () && it.gateway is Inet6Address && (it.gateway?.isAnyLocalAddress == false)

        }?.gateway?.hostAddress?.substringBefore('%')


        values ["dnsServers"] = properties.dnsServers
            .mapNotNull {

				it.hostAddress?.substringBefore ('%')

			}
            .filter {

				it.isNotEmpty ()

			}


        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.P) {

            values ["privateDnsActive"] = properties.isPrivateDnsActive

            values ["privateDnsServerName"] = properties.privateDnsServerName

        }


        var mtu = properties.mtu


        if ((mtu <= 0) && (name != null)) {

            mtu = try {

                NetworkInterface.getByName(name)?.mtu ?: 0

            }

            catch (error: Exception) {

                0

            }

        }


        if (mtu > 0) {

            values ["mtu"] = mtu

        }


        return values

    }


    private fun prefixToMask (prefix: Int): String {

        val length = prefix.coerceIn (0, 32)

        val mask: Long = if (length == 0) 0 else (0xFFFFFFFF shl (32 - length)) and 0xFFFFFFFF


        return "${(mask shr 24) and 0xFF}.${(mask shr 16) and 0xFF}.${(mask shr 8) and 0xFF}.${mask and 0xFF}"

    }


    private fun hasPhonePermission (): Boolean {

        return ContextCompat.checkSelfPermission (this, Manifest.permission.READ_PHONE_STATE) == PackageManager.PERMISSION_GRANTED

    }


    private fun requestPhonePermission (result: MethodChannel.Result) {

        if (hasPhonePermission ()) {

            result.success (true)


            return

        }


        if (pendingPhonePermissionResult != null) {

            result.success (false)


            return

        }


        pendingPhonePermissionResult = result


        ActivityCompat.requestPermissions (
            this,
            arrayOf (Manifest.permission.READ_PHONE_STATE),
            phonePermissionRequestCode
        )

    }


    @SuppressLint ("MissingPermission")
    private fun ensureTelephonyListener (manager: TelephonyManager) {

        if (!hasPhonePermission ()) {

            return

        }


        if ((telephonyCallback != null) || (phoneStateListener != null)) {

            return

        }


        try {

            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {

                val callback = object : TelephonyCallback (), TelephonyCallback.DisplayInfoListener {

                    override fun onDisplayInfoChanged (info: TelephonyDisplayInfo) {

                        cachedNetworkType = info.networkType

                        cachedOverrideType = info.overrideNetworkType

                    }

                }


                telephonyCallback = callback


                manager.registerTelephonyCallback (mainExecutor, callback)

            }

            else if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.R) {

                @Suppress ("DEPRECATION")
                val listener = object : PhoneStateListener () {

                    override fun onDisplayInfoChanged (info: TelephonyDisplayInfo) {

                        cachedNetworkType = info.networkType

                        cachedOverrideType = info.overrideNetworkType

                    }

                }


                phoneStateListener = listener


                @Suppress ("DEPRECATION")
                manager.listen (listener, PhoneStateListener.LISTEN_DISPLAY_INFO_CHANGED)

            }

        }

        catch (error: Exception) {

            telephonyCallback = null

            phoneStateListener = null

        }

    }


    @SuppressLint ("MissingPermission")
    private fun readTelephonyInfo (): Map <String, Any?> {

        val values = mutableMapOf <String, Any?> ()

        val manager = getSystemService (Context.TELEPHONY_SERVICE) as TelephonyManager


        values ["phonePermissionGranted"] = hasPhonePermission ()
        values ["simPresent"] = (manager.simState == TelephonyManager.SIM_STATE_READY)


        val networkName = manager.networkOperatorName

        val simName = manager.simOperatorName


        values ["carrierName"] = when {

            !networkName.isNullOrEmpty () -> networkName

            !simName.isNullOrEmpty () -> simName

            else -> null

        }


        ensureTelephonyListener (manager)


        var networkType: Int? = null


        try {

            networkType = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.N) {

                manager.dataNetworkType

            }

            else {

                @Suppress ("DEPRECATION")
                manager.networkType

            }

        }

        catch (error: Exception) {

            networkType = null

        }


        values ["networkType"] = networkType ?: cachedNetworkType

        values ["overrideNetworkType"] = if ((networkType != null) && (cachedNetworkType == networkType)) {

            cachedOverrideType

        }

        else {

            null

        }


        return values

    }


    override fun onDestroy () {

        try {

            val manager = getSystemService (Context.TELEPHONY_SERVICE) as TelephonyManager


            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {

                (telephonyCallback as? TelephonyCallback)?.let {

                    manager.unregisterTelephonyCallback (it)

                }

            }


            @Suppress ("DEPRECATION")
            (phoneStateListener as? PhoneStateListener)?.let {

                manager.listen (it, PhoneStateListener.LISTEN_NONE)

            }

        }

        catch (error: Exception) {

            // ignore

        }


        telephonyCallback = null

        phoneStateListener = null


        probeExecutor.shutdownNow ()


        super.onDestroy ()

    }


    private fun probeNetworkQuality (hosts: List <String>, count: Int, timeout: Int): Map <String, Any?> {

        for (host in hosts) {

            val stats = pingHost (host, count, timeout) ?: continue


            return stats

        }


        return mapOf <String, Any?> ()

    }


	private fun pingHost (host: String, count: Int, timeout: Int): Map <String, Any?>? {

        var process: Process? = null


        return try {

            val deadline = (count * (timeout + 1)) + 2


            process = ProcessBuilder(
                "/system/bin/ping",
                "-c", count.toString (),
                "-W", timeout.toString (),
                "-w", deadline.toString (),
                host
            ).redirectErrorStream(true).start()


            val output = process.inputStream.bufferedReader().readText()


            process.waitFor ()


            parsePingOutput (host, output, count)

        }

        catch (error: Throwable) {

            null

        }

        finally {

            process?.destroy ()

        }

    }


    private fun parsePingOutput (host: String, output: String, count: Int): Map <String, Any?>? {

        val times = Regex("time[=<]\\s*([0-9]+(?:\\.[0-9]+)?)\\s*ms")
            .findAll(output)
            .mapNotNull{

				it.groupValues[1].toDoubleOrNull()

			}
            .toList()


        val transmitted = Regex("([0-9]+)\\s*packets transmitted")
            .find(output)?.groupValues?.get(1)?.toIntOrNull() ?: count


        val received = Regex("([0-9]+)\\s+received")
            .find(output)?.groupValues?.get(1)?.toIntOrNull() ?: times.size


  		if (times.isEmpty () && (received == 0) && !output.contains ("packets transmitted")) {

			return null

		}


        val loss = Regex("([0-9]+(?:\\.[0-9]+)?)\\s*%\\s*packet loss")
            .find(output)?.groupValues?.get(1)?.toDoubleOrNull()
            ?: if (transmitted > 0) ((transmitted - received).toDouble () * 100 / transmitted) else 100.toDouble ()


        return mapOf (
            "host" to host,
            "pingMs" to if (times.isNotEmpty ()) times.average () else null,
            "packetLoss" to loss.coerceIn (0.0, 100.0),
            "sent" to transmitted,
            "received" to received,
            "approximate" to false
        )

    }

}