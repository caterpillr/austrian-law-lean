import AustrianLawLean.StmkLBG.Fristen
import AustrianLawLean.StmkLBG.Angehoerige
import AustrianLawLean.OoeLBG.Fristen
import AustrianLawLean.KtnBStG.Fristen
import AustrianLawLean.KtnBStG.Angehoerige
import AustrianLawLean.BgldLBG.Fristen

/-!
# Fragen: Bestattungsfristen und Bestimmungsrecht in vier Bundesländern

Beispielfragen an die Module der Landesbestattungsgesetze Steiermark, Oberösterreich, Kärnten und Burgenland (ohne Wien,
dort `WrLBG`). Die Antworten gelten im Modell (siehe Dateikopf der Module), mit den dort genannten Lesarten. Keine Rechtsauskunft.
Siehe README.
-/

namespace AustrianLawLean.Fragen.BestattungLaender

/-- **Frage:** In der Steiermark ist der Totenbeschauschein da, der Tod war am 13. Dezember 2026. Darf die Leiche am
27. Dezember 2026 bestattet werden?
**Antwort:** Ja, am 14. Tag nach dem Tod ist die Bestattung nach § 23 StLBG noch rechtzeitig (Lesart: der Todestag zählt
nicht mit). -/
theorem frage_stmk_vierzehnter_tag :
    AustrianLawLean.StmkLBG.Fristen.erlaubt true ⟨2026, 12, 13⟩ ⟨2026, 12, 27⟩ = true := by
  decide

/-- **Frage:** Wie vorige Frage, aber die Bestattung ist erst am Montag, dem 28. Dezember 2026, vorgesehen. Ist die Frist
des § 23 Satz 1 StLBG noch gewahrt?
**Antwort:** Offen. Der 14. Tag ist ein Sonntag; ob das Fristende dann nach § 903 Satz 3 ABGB auf den Montag rückt, sagt
das Gesetz nicht. Ein längerer Aufschub nach Satz 2 ist nicht modelliert. -/
theorem frage_stmk_fuenfzehnter_tag :
    AustrianLawLean.StmkLBG.Fristen.rechtzeitigW (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) .abgb903
      ⟨2026, 12, 13⟩ ⟨2026, 12, 28⟩ = .offen := by
  decide +kernel

open AustrianLawLean.StmkLBG.Angehoerige in
/-- **Frage:** Gehen in der Steiermark die volljährigen Kinder den Eltern vor, wenn weder eine Ehegattin oder ein Ehegatte
noch eine eingetragene Partnerin oder ein eingetragener Partner lebt, aber Kinder und Eltern da sind und sich die
Berechtigten über die Bestattungsart nicht streiten? Eine ausdrückliche Willenserklärung der verstorbenen Person liegt nicht
vor, und ihr Wille ist auch sonst nicht eindeutig erkennbar.
**Antwort:** Ja, nach § 17 Abs 1 StLBG bestimmen die volljährigen Kinder Art und Ort, die Eltern kommen erst danach. -/
theorem frage_stmk_kinder_vor_eltern :
    bestimmung (fun g => g == .volljaehrigeKinder || g == .eltern) true = .gruppe .volljaehrigeKinder := by
  decide

/-- **Frage:** Der Totenbeschauschein fehlt noch. Darf in der Steiermark bestattet werden, auch innerhalb der Frist?
**Antwort:** Nein, ohne den Schein ist die Bestattung nach § 23 StLBG nie zulässig. -/
theorem frage_stmk_ohne_schein (tod bestattung : AustrianLawLean.Grundlagen.Datum) :
    AustrianLawLean.StmkLBG.Fristen.erlaubt false tod bestattung = false :=
  AustrianLawLean.StmkLBG.Fristen.ohne_schein_nie tod bestattung

/-- **Frage:** In Oberösterreich wird eine Leiche 40 Stunden nach dem Tod bestattet, ohne Kühlung. Ist das im Regelfall
zulässig?
**Antwort:** Nein, nach § 15 Abs 1 OöLBG ist vor Ablauf von 48 Stunden nach dem Tod im Regelfall nicht zu bestatten. -/
theorem frage_ooe_vor_48_stunden :
    AustrianLawLean.OoeLBG.Fristen.erlaubt false 40 = false := by
  decide

/-- **Frage:** In Oberösterreich ist eine geeignete Kühlmöglichkeit vorhanden. Darf die Leiche nach acht Tagen (192 Stunden)
bestattet werden?
**Antwort:** Ja, dann ist „vor Ablauf von zehn Tagen“ nach dem Eintritt des Todes zu bestatten (§ 15 Abs 1 OöLBG). -/
theorem frage_ooe_kuehlung_acht_tage :
    AustrianLawLean.OoeLBG.Fristen.erlaubt true 192 = true := by
  decide

/-- **Frage:** In Kärnten soll die Bestattung 30 Stunden nach dem Tod stattfinden. Ist das zulässig?
**Antwort:** Nein, nach § 14 Abs 1 K-BStG darf die Bestattung nicht vor Ablauf von 36 Stunden nach dem Tod erfolgen. -/
theorem frage_ktn_vor_36_stunden :
    AustrianLawLean.KtnBStG.Fristen.fruehestensZulaessig 30 = false := by
  decide

open AustrianLawLean.KtnBStG.Angehoerige in
/-- **Frage:** In Kärnten leben die Ehegattin, die mit dem Verstorbenen in aufrechter Ehe gelebt hat, und volljährige Nachkommen. Muss die Ehegattin für die Bestattung sorgen?
**Antwort:** Ja, nach § 14 Abs 3 K-BStG hat der Ehegatte oder die eingetragene Partnerin bzw. der eingetragene Partner
die Verpflichtung vor den volljährigen Nachkommen. -/
theorem frage_ktn_ehegattin_vor_kindern :
    obsorge (fun s => s == .ehegatteOderPartner || s == .volljaehrigeNachkommen) false false =
      .stufe .ehegatteOderPartner := by
  decide

open AustrianLawLean.KtnBStG.Angehoerige in
/-- **Frage:** In Kärnten hinterlässt jemand ein zehnjähriges Kind und eine Lebensgefährtin im gemeinsamen Haushalt, sonst
niemanden. Obliegt die Bestattung der Lebensgefährtin?
**Antwort:** Nein, nicht nach § 14 Abs 2: Das Kind ist Angehöriger (Abs 3), und der Haushalt kommt nur in Ermangelung von
Angehörigen zum Zug. Wer statt dessen für die Bestattung zu sorgen hat, reiht das Gesetz nicht (Ergebnis `nichtGeregelt`). -/
theorem frage_ktn_minderjaehriges_kind :
    obsorge (fun s => s == .haushalt) true false = .nichtGeregelt := by
  decide

/-- **Frage:** Im Burgenland wird der Tote 20 Stunden nach dem Tod von der Totenbeschauerin untersucht. Darf die Bestattung
30 Stunden nach dem Tod stattfinden?
**Antwort:** Nein, nicht im Regelfall: § 19 Abs 1 BgldLBG rechnet die 24 Stunden ab der Totenbeschau, hier sind es erst
10 Stunden. Ausnahmen kann die Bürgermeisterin oder der Bürgermeister aus gewichtigen Gründen bewilligen, wenn keine
sanitätspolizeilichen Bedenken bestehen, nach Anhörung der Amtsärztin oder des Amtsarztes (Abs 2). -/
theorem frage_bgld_ab_totenbeschau :
    AustrianLawLean.BgldLBG.Fristen.erlaubtAbTotenbeschau 20 30 = false := by
  decide

/-- **Frage:** Im Burgenland wird der Tote 20 Stunden nach dem Tod untersucht und 60 Stunden nach dem Tod bestattet.
Ist das zulässig?
**Antwort:** Ja, 40 Stunden nach der Totenbeschau liegen innerhalb der Frist von 24 Stunden bis acht Tage (§ 19 Abs 1 BgldLBG). -/
theorem frage_bgld_vierzig_stunden_nach_beschau :
    AustrianLawLean.BgldLBG.Fristen.erlaubtAbTotenbeschau 20 60 = true := by
  decide

end AustrianLawLean.Fragen.BestattungLaender
