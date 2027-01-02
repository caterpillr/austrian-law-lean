import AustrianLawLean.WrUFG.Versehrtenrente

/-!
# Fragen: Unfallfürsorge der Beamten der Stadt Wien (Versehrtenrente)

Beispielfragen an `WrUFG/Versehrtenrente.lean` (§ 7, § 8, § 10 Abs 2, § 16 Abs 1 Unfallfürsorgegesetz 1967 Wien). Wo der Text
schweigt oder die Lesart offen ist, ist die Antwort offen. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.UnfallfuersorgeWien

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.WrUFG.Versehrtenrente

/-- **Frage:** Sie sind Beamtin der Stadt Wien. Nach einem Dienstunfall sind Sie über drei Monate hinaus zu 30 v.H. in Ihrer Erwerbsfähigkeit gemindert, und der Dienstunfall ist festgestellt. Die Minderung wird voraussichtlich länger als ein Jahr bestehen. Haben Sie Anspruch auf Grundrente?
    **Antwort:** Ja. Ab 20 v.H. Minderung über drei Monate gebührt die Grundrente, wenn der Dienstunfall festgestellt ist (§ 7 Abs 1 und 6 Unfallfürsorgegesetz 1967 Wien). Dauert die Minderung voraussichtlich nur bis zu einem Jahr, gebührt stattdessen Versehrtengeld, und während dessen keine Versehrtenrente (§ 16 Abs 1). -/
theorem wien_ufg_frage_grundrente_30 : anspruchAbs1 30 ja = ja := by
  decide

/-- **Frage:** Sie sind in Wien Beamtin. Ihre Minderung ist nach drei Monaten auf 17 v.H. festgestellt, der Dienstunfall ist festgestellt, und es gibt weder eine frühere Schädigung im Sinn des § 7 Abs 2 noch einen früheren Dienstunfall oder eine frühere Berufskrankheit als Wiener Beamtin (§ 14). Bekommen Sie dann Grundrente?
    **Antwort:** Das ist offen. Ob Ihr gemessener Grad oder die Stufe von 20 v.H. zählt, sagt das Gesetz nicht ausdrücklich (§ 7 Abs 1 und § 8 Abs 3). -/
theorem wien_ufg_frage_grundrente_17 : anspruchAbs1 17 ja = offen := by
  decide

/-- **Frage:** Sie sind in Wien Beamter und nach einem festgestellten Dienstunfall zu 14 v.H. gemindert, auch nach drei Monaten, und es gibt weder eine frühere Schädigung im Sinn des § 7 Abs 2 noch einen früheren Dienstunfall oder eine frühere Berufskrankheit als Wiener Beamter (§ 14). Haben Sie Anspruch auf Grundrente?
    **Antwort:** Nein, die Minderung reicht nach § 7 Abs 1 und § 8 Abs 3 nicht an 20 v.H. heran. -/
theorem wien_ufg_frage_grundrente_14 : anspruchAbs1 14 ja = nein := by
  decide

/-- **Frage:** Sie sind Beamter der Stadt Wien und durch einen festgestellten Dienstunfall zu 100 v.H. erwerbsunfähig. Die Bemessungsgrundlage beträgt 3 000 Euro im Monat, und die Minderung wird voraussichtlich länger als ein Jahr dauern. Wie hoch ist Ihre Grundrente?
    **Antwort:** 2 000 Euro im Monat. Die Vollrente sind 66 2/3 v.H. der Bemessungsgrundlage (§ 8 Abs 2 Z 1 Unfallfürsorgegesetz 1967 Wien). -/
theorem wien_ufg_frage_vollrente : grundrente ja 300000 100 = .betrag 200000 := by
  decide

/-- **Frage:** Sie sind Beamter der Stadt Wien, durch einen festgestellten Dienstunfall zu 50 v.H. erwerbsgemindert und haben eine Bemessungsgrundlage von 3 000 Euro. Die Minderung wird voraussichtlich länger als ein Jahr dauern, und frühere Schädigungen im Sinn des § 7 Abs 2 gibt es nicht. Bekommen Sie eine Zusatzrente?
    **Antwort:** Ja. Ab 50 v.H. der Vollrente gebührt eine Zusatzrente von 20 v.H. der Grundrente (§ 10 Abs 1 Z 1 und Abs 2). -/
theorem wien_ufg_frage_zusatzrente : zusatzrente ja nein 300000 50 = .betrag 20000 := by
  decide

end AustrianLawLean.Fragen.UnfallfuersorgeWien
