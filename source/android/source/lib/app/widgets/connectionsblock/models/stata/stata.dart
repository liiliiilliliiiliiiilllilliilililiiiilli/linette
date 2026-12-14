// Connections block global widget - Stata model

class ConnectionsBlockStata {

  final String name;
  final String value;
  final ConnectionsBlockStataQuality quality;


  const ConnectionsBlockStata ({
    required this.name,
    required this.value,
    required this.quality
  });

}



enum ConnectionsBlockStataQuality {

  good,
  medium,
  bad,
  neutral

}