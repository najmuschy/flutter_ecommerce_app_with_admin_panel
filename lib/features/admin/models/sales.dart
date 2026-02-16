class Sales {
  int? totalEarnings;
  int? mobilesEarnings;
  int? fashionEarnings;
  int? appliancesEarnings;
  int? booksEarnings;
  int? essentialsEarnings;

  Sales(
      {this.totalEarnings,
        this.mobilesEarnings,
        this.fashionEarnings,
        this.appliancesEarnings,
        this.booksEarnings,
        this.essentialsEarnings});

  Sales.fromJson(Map<String, dynamic> json) {
    totalEarnings = json['totalEarnings'];
    mobilesEarnings = json['mobilesEarnings'];
    fashionEarnings = json['fashionEarnings'];
    appliancesEarnings = json['appliancesEarnings'];
    booksEarnings = json['booksEarnings'];
    essentialsEarnings = json['essentialsEarnings'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['totalEarnings'] = this.totalEarnings;
    data['mobilesEarnings'] = this.mobilesEarnings;
    data['fashionEarnings'] = this.fashionEarnings;
    data['appliancesEarnings'] = this.appliancesEarnings;
    data['booksEarnings'] = this.booksEarnings;
    data['essentialsEarnings'] = this.essentialsEarnings;
    return data;
  }
}