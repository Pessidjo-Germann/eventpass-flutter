enum Currency {
  jmd('JMD', r'J$'),
  usd('USD', r'US$')
  ;

  const Currency(this.code, this.symbol);

  final String code;
  final String symbol;
}
