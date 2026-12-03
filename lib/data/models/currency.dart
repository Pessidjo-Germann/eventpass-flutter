enum Currency {
  jmd('JMD', r'J$', 1),
  usd('USD', r'US$', 157)
  ;

  const Currency(this.code, this.symbol, this.jmdPerUnit);

  final String code;
  final String symbol;
  final double jmdPerUnit;

  double fromJmd(num amount) => amount / jmdPerUnit;
}
