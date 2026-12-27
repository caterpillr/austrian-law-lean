/- erzeugt von tools/laendervertraege.py, nicht von Hand ändern. Quelle: RIS (Rechtsinformationssystem des Bundes),
CC BY 4.0, Abruf 27. 12. 2026. Keine Rechtsauskunft. Siehe README. -/

namespace AustrianLawLean.Gruppen.Sicherheitsvertraege

/-- Die Partnerstaaten der Liste (auch frühere Staaten). -/
inductive Staat where
  | albanien
  | argentinien
  | aserbaidschan
  | belarus
  | benin
  | bosnienUndHerzegowina
  | bulgarien
  | china
  | deutschland
  | estland
  | finnland
  | frankreich
  | georgien
  | ghana
  | griechenland
  | italien
  | jordanien
  | kosovo
  | kroatien
  | lettland
  | libanon
  | liechtenstein
  | luxemburg
  | marokko
  | moldau
  | montenegro
  | niederlande
  | nordmazedonien
  | polen
  | rumaenien
  | russland
  | schweiz
  | senegal
  | serbien
  | serbienUndMontenegro
  | slowakei
  | slowenien
  | sowjetunionUdssr
  | spanien
  | suedafrika
  | tadschikistan
  | tschechien
  | ukraine
  | ungarn
  | usa
  | usbekistan
  | zypern
  deriving DecidableEq, Repr

/-- Die Spalten der Seite „Polizei, Sicherheit und Katastrophenhilfe“. -/
inductive Art where
  | polizei
  | kriminalitaet
  | geheimschutz
  | militaer
  | katastrophenhilfe
  | strahlenschutz
  | sonstiges
  deriving DecidableEq, Repr

/-- Ein Vertrag in einer Spalte. `nachtrag`: Änderung, Ergänzung, Durchführung oder sonst ein Nachtrag; `eingeschraenkt`: das RIS führt Teile als suspendiert. -/
structure Vertrag where
  staat : Staat
  art : Art
  gesetzesnummer : Nat
  fundstelle : String
  nachtrag : Bool
  eingeschraenkt : Bool
  deriving DecidableEq, Repr

/-- Die 118 Einträge, nach Staat und Spalte geordnet. -/
def vertraege : List Vertrag := [
  ⟨.albanien, .katastrophenhilfe, 20007357, "BGBl. III Nr. 107/2011", false, false⟩,
  ⟨.albanien, .polizei, 20005586, "BGBl. III Nr. 134/2007", false, false⟩,
  ⟨.argentinien, .militaer, 10005489, "BGBl. Nr. 450/1981", false, false⟩,
  ⟨.aserbaidschan, .polizei, 20004650, "BGBl. III Nr. 44/2006", false, false⟩,
  ⟨.belarus, .strahlenschutz, 20004296, "BGBl. III Nr. 175/2005", false, false⟩,
  ⟨.benin, .militaer, 20003867, "BGBl. III Nr. 140/2004", false, false⟩,
  ⟨.bosnienUndHerzegowina, .geheimschutz, 20011257, "BGBl. III Nr. 118/2020", false, false⟩,
  ⟨.bosnienUndHerzegowina, .polizei, 20005456, "BGBl. III Nr. 99/2007", false, false⟩,
  ⟨.bulgarien, .geheimschutz, 20006068, "BGBl. III Nr. 159/2008", false, false⟩,
  ⟨.bulgarien, .polizei, 20002215, "BGBl. III Nr. 206/2002", false, false⟩,
  ⟨.china, .kriminalitaet, 20010715, "BGBl. III Nr. 97/2019", false, false⟩,
  ⟨.deutschland, .geheimschutz, 20005327, "BGBl. III Nr. 54/2007", false, false⟩,
  ⟨.deutschland, .katastrophenhilfe, 10005818, "BGBl. Nr. 489/1992", false, false⟩,
  ⟨.deutschland, .militaer, 20006501, "BGBl. III Nr. 113/2009", false, false⟩,
  ⟨.deutschland, .militaer, 20013202, "BGBl. III Nr. 76/2026", false, false⟩,
  ⟨.deutschland, .polizei, 10006060, "BGBl. III Nr. 59/1998", false, false⟩,
  ⟨.deutschland, .polizei, 20004503, "BGBl. III Nr. 210/2005", false, false⟩,
  ⟨.deutschland, .polizei, 20010143, "BGBl. III Nr. 18/2018", false, false⟩,
  ⟨.deutschland, .strahlenschutz, 10006973, "BGBl. Nr. 128/1989", false, false⟩,
  ⟨.deutschland, .strahlenschutz, 10007582, "BGBl. Nr. 892/1994", true, false⟩,
  ⟨.estland, .geheimschutz, 20006697, "BGBl. III Nr. 6/2010", false, false⟩,
  ⟨.finnland, .geheimschutz, 20010199, "BGBl. III Nr. 77/2018", false, false⟩,
  ⟨.frankreich, .geheimschutz, 20006358, "BGBl. III Nr. 44/2009", false, false⟩,
  ⟨.frankreich, .militaer, 20009800, "BGBl. III Nr. 7/2017", false, false⟩,
  ⟨.georgien, .geheimschutz, 20007467, "BGBl. III Nr. 147/2011", false, false⟩,
  ⟨.georgien, .katastrophenhilfe, 20012723, "BGBl. III Nr. 174/2024", false, false⟩,
  ⟨.georgien, .polizei, 20006975, "BGBl. III Nr. 124/2010", false, false⟩,
  ⟨.ghana, .militaer, 20010015, "BGBl. III Nr. 175/2017", false, false⟩,
  ⟨.griechenland, .militaer, 20000320, "BGBl. III Nr. 7/2000", false, false⟩,
  ⟨.italien, .geheimschutz, 20012028, "BGBl. III Nr. 145/2022", false, false⟩,
  ⟨.italien, .polizei, 20000519, "BGBl. III Nr. 52/2000", false, false⟩,
  ⟨.italien, .polizei, 20009838, "BGBl. III Nr. 47/2017", false, false⟩,
  ⟨.jordanien, .katastrophenhilfe, 20004215, "BGBl. III Nr. 119/2005", false, false⟩,
  ⟨.jordanien, .kriminalitaet, 20010779, "BGBl. III Nr. 179/2019", false, false⟩,
  ⟨.jordanien, .militaer, 20013219, "BGBl. III Nr. 85/2026", false, false⟩,
  ⟨.jordanien, .polizei, 20003367, "BGBl. III Nr. 33/2004", false, false⟩,
  ⟨.kosovo, .polizei, 20006838, "BGBl. III Nr. 65/2010", false, false⟩,
  ⟨.kroatien, .geheimschutz, 20010600, "BGBl. III Nr. 31/2019", false, false⟩,
  ⟨.kroatien, .katastrophenhilfe, 20004867, "BGBl. III Nr. 131/2006", false, false⟩,
  ⟨.kroatien, .polizei, 20006034, "BGBl. III Nr. 141/2008", false, false⟩,
  ⟨.lettland, .geheimschutz, 20006075, "BGBl. III Nr. 160/2008", false, false⟩,
  ⟨.lettland, .polizei, 20003329, "BGBl. III Nr. 19/2004", false, false⟩,
  ⟨.libanon, .polizei, 20012398, "BGBl. III Nr. 178/2023", false, false⟩,
  ⟨.liechtenstein, .katastrophenhilfe, 10010922, "BGBl. Nr. 758/1995", false, false⟩,
  ⟨.liechtenstein, .polizei, 20012190, "BGBl. III Nr. 39/2023", false, false⟩,
  ⟨.liechtenstein, .sonstiges, 10002636, "BGBl. Nr. 354/1983", false, false⟩,
  ⟨.luxemburg, .geheimschutz, 20009454, "BGBl. III Nr. 5/2016", false, false⟩,
  ⟨.marokko, .katastrophenhilfe, 20007311, "BGBl. III Nr. 90/2011", false, false⟩,
  ⟨.moldau, .katastrophenhilfe, 20008569, "BGBl. III Nr. 226/2013", false, false⟩,
  ⟨.moldau, .kriminalitaet, 20007333, "BGBl. III Nr. 99/2011", false, false⟩,
  ⟨.moldau, .polizei, 20012426, "BGBl. III Nr. 197/2023", false, false⟩,
  ⟨.montenegro, .polizei, 20009307, "BGBl. III Nr. 136/2015", false, false⟩,
  ⟨.niederlande, .kriminalitaet, 10001486, "BGBl. III Nr. 184/1997", false, false⟩,
  ⟨.niederlande, .kriminalitaet, 20000041, "BGBl. III Nr. 126/1999", false, false⟩,
  ⟨.nordmazedonien, .geheimschutz, 20010547, "BGBl. III Nr. 224/2018", false, false⟩,
  ⟨.nordmazedonien, .polizei, 20007319, "BGBl. III Nr. 94/2011", false, false⟩,
  ⟨.polen, .geheimschutz, 20009025, "BGBl. III Nr. 218/2014", false, false⟩,
  ⟨.polen, .kriminalitaet, 10002848, "BGBl. Nr. 261/1988", false, false⟩,
  ⟨.polen, .kriminalitaet, 20003151, "BGBl. III Nr. 139/2003", false, false⟩,
  ⟨.polen, .strahlenschutz, 10007063, "BGBl. Nr. 643/1990", false, false⟩,
  ⟨.rumaenien, .geheimschutz, 20004383, "BGBl. III Nr. 186/2005", false, false⟩,
  ⟨.russland, .katastrophenhilfe, 20010618, "BGBl. III Nr. 49/2019", false, false⟩,
  ⟨.russland, .strahlenschutz, 10007103, "BGBl. Nr. 130/1990", false, false⟩,
  ⟨.schweiz, .geheimschutz, 20005213, "BGBl. III Nr. 3/2007", false, false⟩,
  ⟨.schweiz, .katastrophenhilfe, 20001838, "BGBl. III Nr. 29/2002", false, false⟩,
  ⟨.schweiz, .katastrophenhilfe, 20007469, "BGBl. III Nr. 151/2011", false, false⟩,
  ⟨.schweiz, .militaer, 20001084, "BGBl. III Nr. 214/2000", false, false⟩,
  ⟨.schweiz, .militaer, 20003378, "BGBl. III Nr. 47/2004", false, false⟩,
  ⟨.schweiz, .militaer, 20005132, "BGBl. III Nr. 167/2006", false, false⟩,
  ⟨.schweiz, .militaer, 20010546, "BGBl. III Nr. 214/2018", false, false⟩,
  ⟨.schweiz, .militaer, 20010577, "BGBl. III Nr. 16/2019", true, false⟩,
  ⟨.schweiz, .strahlenschutz, 20001014, "BGBl. III Nr. 201/2000", false, false⟩,
  ⟨.senegal, .militaer, 20011562, "BGBl. III Nr. 76/2021", false, false⟩,
  ⟨.serbien, .katastrophenhilfe, 20012722, "BGBl. III Nr. 173/2024", false, false⟩,
  ⟨.serbien, .militaer, 20005556, "BGBl. III Nr. 125/2007", false, false⟩,
  ⟨.serbien, .militaer, 20012301, "BGBl. III Nr. 102/2023", false, false⟩,
  ⟨.serbienUndMontenegro, .kriminalitaet, 20003939, "BGBl. III Nr. 20/2005", false, false⟩,
  ⟨.slowakei, .geheimschutz, 20005779, "BGBl. III Nr. 44/2008", false, false⟩,
  ⟨.slowakei, .katastrophenhilfe, 10011136, "BGBl. III Nr. 155/1998", false, false⟩,
  ⟨.slowakei, .katastrophenhilfe, 20012965, "BGBl. III Nr. 135/2025", false, false⟩,
  ⟨.slowakei, .polizei, 20004104, "BGBl. III Nr. 72/2005", false, false⟩,
  ⟨.slowakei, .polizei, 20005910, "BGBl. III Nr. 75/2008", false, false⟩,
  ⟨.slowakei, .strahlenschutz, 10007102, "BGBl. Nr. 565/1990", false, false⟩,
  ⟨.slowenien, .geheimschutz, 20006471, "BGBl. III Nr. 94/2009", false, false⟩,
  ⟨.slowenien, .katastrophenhilfe, 10011108, "BGBl. III Nr. 87/1998", false, false⟩,
  ⟨.slowenien, .katastrophenhilfe, 20004385, "BGBl. III Nr. 188/2005", false, false⟩,
  ⟨.slowenien, .polizei, 20004037, "BGBl. III Nr. 51/2005", false, false⟩,
  ⟨.slowenien, .strahlenschutz, 10008016, "BGBl. III Nr. 176/1998", false, false⟩,
  ⟨.sowjetunionUdssr, .strahlenschutz, 10007031, "BGBl. Nr. 130/1990", false, false⟩,
  ⟨.spanien, .geheimschutz, 20007966, "BGBl. III Nr. 127/2012", false, false⟩,
  ⟨.suedafrika, .polizei, 20003870, "BGBl. III Nr. 143/2004", false, false⟩,
  ⟨.tadschikistan, .strahlenschutz, 10007037, "BGBl. Nr. 130/1990", false, false⟩,
  ⟨.tschechien, .geheimschutz, 20006472, "BGBl. III Nr. 95/2009", false, false⟩,
  ⟨.tschechien, .katastrophenhilfe, 20001085, "BGBl. III Nr. 215/2000", false, false⟩,
  ⟨.tschechien, .katastrophenhilfe, 20009709, "BGBl. III Nr. 213/2016", false, false⟩,
  ⟨.tschechien, .polizei, 20005587, "BGBl. III Nr. 135/2007", false, false⟩,
  ⟨.tschechien, .strahlenschutz, 10007106, "BGBl. Nr. 565/1990", false, false⟩,
  ⟨.tschechien, .strahlenschutz, 20006843, "BGBl. III Nr. 67/2010", true, false⟩,
  ⟨.tschechien, .strahlenschutz, 20006844, "BGBl. III Nr. 68/2010", true, false⟩,
  ⟨.tschechien, .strahlenschutz, 20007471, "BGBl. III Nr. 148/2011", false, false⟩,
  ⟨.tschechien, .strahlenschutz, 20007473, "BGBl. III Nr. 149/2011", false, false⟩,
  ⟨.ukraine, .kriminalitaet, 20009229, "BGBl. III Nr. 97/2015", false, false⟩,
  ⟨.ukraine, .strahlenschutz, 10008012, "BGBl. III Nr. 152/1998", false, false⟩,
  ⟨.ungarn, .geheimschutz, 20008551, "BGBl. III Nr. 201/2013", false, false⟩,
  ⟨.ungarn, .katastrophenhilfe, 10011105, "BGBl. III Nr. 76/1998", false, false⟩,
  ⟨.ungarn, .katastrophenhilfe, 10012475, "BGBl. Nr. 619/1995", false, false⟩,
  ⟨.ungarn, .katastrophenhilfe, 20012966, "BGBl. III Nr. 136/2025", false, false⟩,
  ⟨.ungarn, .kriminalitaet, 20004823, "BGBl. III Nr. 99/2006", false, false⟩,
  ⟨.ungarn, .polizei, 20005701, "BGBl. III Nr. 7/2008", false, false⟩,
  ⟨.ungarn, .strahlenschutz, 10006855, "BGBl. Nr. 454/1987", false, false⟩,
  ⟨.usa, .kriminalitaet, 20007183, "BGBl. III Nr. 28/2011", false, false⟩,
  ⟨.usa, .kriminalitaet, 20007867, "BGBl. III Nr. 89/2012", false, false⟩,
  ⟨.usa, .kriminalitaet, 20008450, "BGBl. III Nr. 145/2013", true, false⟩,
  ⟨.usa, .militaer, 20006584, "BGBl. III Nr. 129/2009", false, false⟩,
  ⟨.usa, .militaer, 20010673, "BGBl. III Nr. 75/2019", false, false⟩,
  ⟨.usbekistan, .kriminalitaet, 20001974, "BGBl. III Nr. 91/2002", false, false⟩,
  ⟨.zypern, .geheimschutz, 20009203, "BGBl. III Nr. 78/2015", false, false⟩,
  ⟨.zypern, .katastrophenhilfe, 20008926, "BGBl. III Nr. 162/2014", false, false⟩
]

end AustrianLawLean.Gruppen.Sicherheitsvertraege
