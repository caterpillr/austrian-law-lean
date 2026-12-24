import AustrianLawLean.ABGB.Angehoerigenbuergschaft

/-!
# Fragen: Haftung naher Angehöriger (§ 879 ABGB)

Beispielfragen zu `ABGB.Angehoerigenbuergschaft` (Issue #397). Gemeint ist die Haftung volljähriger Familienangehöriger ohne zulängliches
Einkommen und Vermögen gegenüber einem Kreditgeber. Ob die einzelnen Merkmale vorliegen, wertet das Gericht; hier sind es Annahmen.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Angehoerigenbuergschaft

open AustrianLawLean.ABGB.Angehoerigenbuergschaft Grundlagen.Wertung

/-- **Frage:** Schuld und Leistungsfähigkeit der Bürgin klaffen krass auseinander, sie wurde aber weder unter Druck gesetzt noch getäuscht
    oder sonst in ihrer Entscheidungsfreiheit beeinträchtigt. Ist die Bürgschaft deshalb schon sittenwidrig?
    **Antwort:** Nein, nach dieser Fallgruppe nicht (OGH 6 Ob 117/00z): Ohne verdünnte Entscheidungsfreiheit genügt das Missverhältnis nicht.
    Eine richterliche Mäßigung nach § 25d KSchG bleibt möglich, wenn die Bürgin als
    Verbraucherin ab dem 1. 1. 1997 unterschrieben hat. -/
theorem frage_nur_missverhaeltnis : sittenwidrig { missverhaeltnis := .ja, freiheit := .nein } = .nein :=
  ogh_6ob117_00z

/-- **Frage:** Das Missverhältnis, die drei Elemente und ihr Gewicht stehen fest, der Bürge ist aber geschäftlich nicht unerfahren. Ist die
    Bürgschaft sittenwidrig?
    **Antwort:** Offen: Nach dem Wortlaut von OGH RS0048300 nicht, denn die Unerfahrenheit fehlt; nach OGH 8 Ob 253/99k kann ihr Fehlen
    zurücktreten, wenn andere Umstände schwer wiegen (die Sache wurde dort zurückverwiesen). Das Modell entscheidet zwischen beiden nicht. -/
theorem frage_nicht_unerfahren : sittenwidrig musterNichtUnerfahren = .offen :=
  lesarten_verschieden.2.2

/-- **Frage:** Dieselben Umstände, und der Bürge ist unerfahren und hat kein wesentliches eigenes Interesse am Kredit. Ist die Bürgschaft
    dann sittenwidrig?
    **Antwort:** Ja, im Modell: Beide Lesarten kommen zum selben Ergebnis. Dass die genannten Merkmale dafür auch genügen, ist eine Lesart. -/
theorem frage_unerfahren_ohne_interesse : sittenwidrig musterAlles = .ja := by decide

end AustrianLawLean.Fragen.Angehoerigenbuergschaft
