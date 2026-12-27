/- erzeugt von tools/laendervertraege.py, nicht von Hand ändern. Quelle: RIS (Rechtsinformationssystem des Bundes),
CC BY 4.0, Abruf 27. 12. 2026. Keine Rechtsauskunft. Siehe README. -/

namespace AustrianLawLean.Gruppen.Konsularvertraege

/-- Die Partner der Liste (Staaten, auch frühere, und Organisationen). -/
inductive Staat where
  | agenturDerEuFuerGrundrechte
  | aegypten
  | bulgarien
  | bundesrepublikJugoslawien
  | china
  | energiegemeinschaft
  | estland
  | europaeischeAgenturFuerItGrosssysteme
  | europaeischeGemeinschaften
  | europaeischePatentorganisation
  | europaeischeWeltraumorganisationEsa
  | internationaleAntiKorruptionsakademieIaca
  | internationaleAtomenergieOrganisationIaeo
  | internationaleKommissionZumSchutzDerDonau
  | internationaleOrganisationFuerMigrationIom
  | internationalesZentrumFuerMigrationspolitikIcmpd
  | interpol
  | jointViennaInstitute
  | jugoslawien
  | kommissionDerEuropaeischenGemeinschaften
  | malteserorden
  | montenegro
  | opec
  | organisationFuerDasVerbotChemischerWaffenOpcw
  | polen
  | russland
  | schweiz
  | sekretariatDerAlpenkonvention
  | slowakei
  | sowjetunionUdssr
  | tschechien
  | ukraine
  | unesco
  | ungarn
  | unido
  | usa
  | vereinigtesKoenigreich
  | vereinteNationenUno
  | vorbereitendeKommissionDerAtomteststoppOrganisationCtbto
  | weltgesundheitsorganisationWho
  | welttourismusorganisation
  deriving DecidableEq, Repr

/-- Die Spalten der Seite „Botschaften, Konsulate und internationale Organisationen“. -/
inductive Art where
  | konsular
  | vertretung
  | visum
  | sitz
  | gemeinsam
  | tagung
  | weiteresAbkommen
  deriving DecidableEq, Repr

/-- Ein Vertrag in einer Spalte. `nachtrag`: Zusatz, Änderung, Protokoll oder sonst ein Nachtrag. -/
structure Vertrag where
  staat : Staat
  art : Art
  gesetzesnummer : Nat
  fundstelle : String
  nachtrag : Bool
  deriving DecidableEq, Repr

/-- Die 88 Einträge, nach Staat und Spalte geordnet. -/
def vertraege : List Vertrag := [
  ⟨.agenturDerEuFuerGrundrechte, .sitz, 20007121, "BGBl. III Nr. 10/2011", false⟩,
  ⟨.agenturDerEuFuerGrundrechte, .sitz, 20007694, "BGBl. III Nr. 37/2012", true⟩,
  ⟨.aegypten, .konsular, 10000181, "BGBl. II Nr. 262/1934", false⟩,
  ⟨.bulgarien, .konsular, 10000608, "BGBl. Nr. 342/1976", false⟩,
  ⟨.bundesrepublikJugoslawien, .konsular, 10000444, "BGBl. Nr. 378/1968", false⟩,
  ⟨.china, .vertretung, 10001485, "BGBl. III Nr. 157/1997", false⟩,
  ⟨.china, .vertretung, 20005340, "BGBl. III Nr. 57/2007", false⟩,
  ⟨.china, .vertretung, 20010145, "BGBl. III Nr. 21/2018", false⟩,
  ⟨.energiegemeinschaft, .sitz, 20005423, "BGBl. III Nr. 87/2007", false⟩,
  ⟨.estland, .konsular, 10001777, "BGBl. Nr. 266/1929", false⟩,
  ⟨.europaeischeAgenturFuerItGrosssysteme, .sitz, 20008618, "BGBl. III Nr. 279/2013", false⟩,
  ⟨.europaeischeGemeinschaften, .sitz, 20000400, "BGBl. III Nr. 24/2000", true⟩,
  ⟨.europaeischePatentorganisation, .sitz, 10001066, "BGBl. Nr. 672/1990", false⟩,
  ⟨.europaeischePatentorganisation, .sitz, 20001019, "BGBl. III Nr. 207/2000", true⟩,
  ⟨.europaeischeWeltraumorganisationEsa, .weiteresAbkommen, 10009632, "BGBl. Nr. 95/1987", false⟩,
  ⟨.internationaleAntiKorruptionsakademieIaca, .sitz, 20007884, "BGBl. III Nr. 100/2012", false⟩,
  ⟨.internationaleAtomenergieOrganisationIaeo, .gemeinsam, 10000659, "BGBl. Nr. 465/1979", false⟩,
  ⟨.internationaleAtomenergieOrganisationIaeo, .gemeinsam, 10000683, "BGBl. Nr. 417/1980", false⟩,
  ⟨.internationaleAtomenergieOrganisationIaeo, .gemeinsam, 10000711, "BGBl. Nr. 363/1981", false⟩,
  ⟨.internationaleAtomenergieOrganisationIaeo, .gemeinsam, 10000724, "BGBl. Nr. 364/1981", false⟩,
  ⟨.internationaleAtomenergieOrganisationIaeo, .gemeinsam, 10001550, "BGBl. III Nr. 74/1998", true⟩,
  ⟨.internationaleAtomenergieOrganisationIaeo, .gemeinsam, 20003059, "BGBl. III Nr. 131/2003", true⟩,
  ⟨.internationaleAtomenergieOrganisationIaeo, .sitz, 10000318, "BGBl. Nr. 82/1958", false⟩,
  ⟨.internationaleAtomenergieOrganisationIaeo, .sitz, 10000319, "BGBl. Nr. 413/1971", true⟩,
  ⟨.internationaleAtomenergieOrganisationIaeo, .sitz, 10000413, "BGBl. Nr. 40/1965", true⟩,
  ⟨.internationaleAtomenergieOrganisationIaeo, .sitz, 10000657, "BGBl. Nr. 463/1979", false⟩,
  ⟨.internationaleAtomenergieOrganisationIaeo, .sitz, 10000725, "BGBl. Nr. 366/1981", false⟩,
  ⟨.internationaleAtomenergieOrganisationIaeo, .sitz, 10000740, "BGBl. Nr. 218/1982", true⟩,
  ⟨.internationaleAtomenergieOrganisationIaeo, .sitz, 10001581, "BGBl. III Nr. 37/1999", true⟩,
  ⟨.internationaleAtomenergieOrganisationIaeo, .weiteresAbkommen, 10000812, "BGBl. Nr. 326/1985", false⟩,
  ⟨.internationaleAtomenergieOrganisationIaeo, .weiteresAbkommen, 10005375, "BGBl. Nr. 239/1972", false⟩,
  ⟨.internationaleKommissionZumSchutzDerDonau, .sitz, 20001621, "BGBl. III Nr. 227/2001", false⟩,
  ⟨.internationaleOrganisationFuerMigrationIom, .sitz, 20008887, "BGBl. III Nr. 115/2014", false⟩,
  ⟨.internationalesZentrumFuerMigrationspolitikIcmpd, .sitz, 20000929, "BGBl. III Nr. 145/2000", false⟩,
  ⟨.interpol, .sitz, 20005812, "BGBl. III Nr. 65/2008", false⟩,
  ⟨.interpol, .tagung, 20009863, "BGBl. III Nr. 66/2017", false⟩,
  ⟨.interpol, .tagung, 20012395, "BGBl. III Nr. 177/2023", false⟩,
  ⟨.jointViennaInstitute, .sitz, 10001487, "BGBl. III Nr. 187/1997", false⟩,
  ⟨.jugoslawien, .konsular, 10000454, "BGBl. Nr. 378/1968", false⟩,
  ⟨.kommissionDerEuropaeischenGemeinschaften, .sitz, 10000962, "BGBl. Nr. 37/1988", false⟩,
  ⟨.malteserorden, .weiteresAbkommen, 10011839, "BGBl. Nr. 447/1989", false⟩,
  ⟨.montenegro, .konsular, 20005550, "BGBl. Nr. 378/1968", false⟩,
  ⟨.opec, .sitz, 10000559, "BGBl. Nr. 382/1974", false⟩,
  ⟨.opec, .sitz, 10000743, "BGBl. Nr. 248/1982", false⟩,
  ⟨.opec, .sitz, 10000766, "BGBl. Nr. 274/1983", true⟩,
  ⟨.organisationFuerDasVerbotChemischerWaffenOpcw, .sitz, 20002217, "BGBl. III Nr. 200/2002", false⟩,
  ⟨.polen, .konsular, 10000582, "BGBl. Nr. 383/1975", false⟩,
  ⟨.russland, .konsular, 10000349, "BGBl. Nr. 21/1960", false⟩,
  ⟨.russland, .konsular, 10000580, "BGBl. Nr. 459/1975", true⟩,
  ⟨.russland, .vertretung, 20007218, "BGBl. III Nr. 44/2011", false⟩,
  ⟨.russland, .visum, 10005462, "BGBl. Nr. 227/1978", false⟩,
  ⟨.schweiz, .vertretung, 20009474, "BGBl. III Nr. 21/2016", false⟩,
  ⟨.sekretariatDerAlpenkonvention, .sitz, 20003246, "BGBl. III Nr. 5/2004", false⟩,
  ⟨.slowakei, .konsular, 10000660, "BGBl. Nr. 526/1980", false⟩,
  ⟨.slowakei, .vertretung, 20006640, "BGBl. III Nr. 138/2009", false⟩,
  ⟨.sowjetunionUdssr, .konsular, 10000069, "BGBl. Nr. 147/1922", false⟩,
  ⟨.sowjetunionUdssr, .konsular, 10000072, "BGBl. Nr. 525/1923", true⟩,
  ⟨.sowjetunionUdssr, .konsular, 10000347, "BGBl. Nr. 21/1960", false⟩,
  ⟨.sowjetunionUdssr, .konsular, 10000584, "BGBl. Nr. 459/1975", true⟩,
  ⟨.sowjetunionUdssr, .visum, 10005452, "BGBl. Nr. 227/1978", false⟩,
  ⟨.tschechien, .konsular, 10000710, "BGBl. Nr. 526/1980", false⟩,
  ⟨.ukraine, .visum, 10005463, "BGBl. Nr. 227/1978", false⟩,
  ⟨.unesco, .weiteresAbkommen, 20011282, "BGBl. III Nr. 147/2020", false⟩,
  ⟨.ungarn, .konsular, 10000623, "BGBl. Nr. 146/1977", false⟩,
  ⟨.ungarn, .vertretung, 20004187, "BGBl. III Nr. 93/2005", false⟩,
  ⟨.ungarn, .vertretung, 20004556, "BGBl. III Nr. 14/2006", false⟩,
  ⟨.unido, .gemeinsam, 10001550, "BGBl. III Nr. 74/1998", true⟩,
  ⟨.unido, .sitz, 10001530, "BGBl. III Nr. 100/1998", false⟩,
  ⟨.usa, .konsular, 10000156, "BGBl. Nr. 192/1931", false⟩,
  ⟨.usa, .konsular, 10000159, "BGBl. Nr. 193/1931", true⟩,
  ⟨.vereinigtesKoenigreich, .konsular, 10000401, "BGBl. Nr. 19/1964", false⟩,
  ⟨.vereinteNationenUno, .gemeinsam, 10000659, "BGBl. Nr. 465/1979", false⟩,
  ⟨.vereinteNationenUno, .gemeinsam, 10000683, "BGBl. Nr. 417/1980", false⟩,
  ⟨.vereinteNationenUno, .gemeinsam, 10000711, "BGBl. Nr. 363/1981", false⟩,
  ⟨.vereinteNationenUno, .gemeinsam, 10000724, "BGBl. Nr. 364/1981", false⟩,
  ⟨.vereinteNationenUno, .gemeinsam, 10001550, "BGBl. III Nr. 74/1998", true⟩,
  ⟨.vereinteNationenUno, .gemeinsam, 20003059, "BGBl. III Nr. 131/2003", true⟩,
  ⟨.vereinteNationenUno, .sitz, 10000749, "BGBl. Nr. 31/1982", false⟩,
  ⟨.vereinteNationenUno, .sitz, 10001408, "BGBl. Nr. 846/1995", false⟩,
  ⟨.vereinteNationenUno, .sitz, 10001529, "BGBl. III Nr. 99/1998", false⟩,
  ⟨.vereinteNationenUno, .tagung, 10000865, "BGBl. Nr. 368/1986", false⟩,
  ⟨.vereinteNationenUno, .tagung, 10001130, "BGBl. Nr. 354/1991", false⟩,
  ⟨.vereinteNationenUno, .tagung, 10001313, "BGBl. Nr. 679/1994", false⟩,
  ⟨.vereinteNationenUno, .tagung, 10004388, "BGBl. Nr. 223/1983", false⟩,
  ⟨.vereinteNationenUno, .weiteresAbkommen, 20001692, "BGBl. Nr. 48/1949", false⟩,
  ⟨.vorbereitendeKommissionDerAtomteststoppOrganisationCtbto, .sitz, 10001488, "BGBl. III Nr. 188/1997", false⟩,
  ⟨.weltgesundheitsorganisationWho, .tagung, 20003514, "BGBl. III Nr. 91/2004", false⟩,
  ⟨.welttourismusorganisation, .tagung, 10001519, "BGBl. III Nr. 96/1997", false⟩
]

end AustrianLawLean.Gruppen.Konsularvertraege
