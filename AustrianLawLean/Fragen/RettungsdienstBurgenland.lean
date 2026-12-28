import AustrianLawLean.BgldRDG.Anerkennung
import AustrianLawLean.BgldRDG.Beitrag
import AustrianLawLean.BgldRDG.Vertraege
import AustrianLawLean.BgldRDG.Besonderer
import AustrianLawLean.BgldRDG.Beirat
import AustrianLawLean.BgldRDG.Pflichten

/-!
# Fragen zu Organisation und Hilfeleistung nach dem Burgenländischen Rettungsgesetz 2024

Keine Rechtsauskunft. Siehe README.

Die Fassung ist die vom 25. Dezember 2026; vor dem 1. Juli 2024 gilt das Gesetz nicht (§ 21 Abs 1). Wo das Gesetz schweigt oder
eine Wertung offen ist, steht ‚Offen‘.
-/

namespace AustrianLawLean.Fragen.RettungsdienstBurgenland

open AustrianLawLean.BgldRDG

/-- **Frage:** Sie könnten im Burgenland eine Person aus Lebensgefahr nur retten, wenn Sie dabei Ihr eigenes Leben gefährden. Ist
    Ihnen diese Hilfe nach dem Rettungsgesetz zumutbar?
    **Antwort:** Nein. Im Burgenland ist Hilfe insbesondere dann nicht zumutbar, wenn sie nur unter Gefährdung Ihres Lebens oder
    Ihrer Gesundheit möglich wäre. Ob Sie dann stattdessen Hilfe verständigen müssen (§ 15 Abs 2), lässt der Text offen; rufen
    Sie im Zweifel die Rettung. Was das Strafrecht verlangt (§ 95 StGB), ist damit nicht beantwortet. -/
example : ({ Pflichten.musterZeuge with nurUnterEigengefaehrdung := .ja } : Pflichten.Zeuge).zumutbar = .nein := rfl

/-- **Frage:** Im örtlichen Rettungsdienst hat die Rettung im Burgenland beim Einsatz am 2. März 2026 Ihr Grundstück benützt. Reicht es, wenn Ihr schriftlicher
    Anspruch auf Entschädigung am 31. März 2026 bei der Gemeinde einlangt?
    **Antwort:** Offen. Verlassen Sie sich nicht darauf: Beginnen die vier Wochen im Burgenland am Einsatztag, enden sie am
    30. März. Das Gesetz sagt nicht, wann sie beginnen und ob es reicht, das Schreiben bis dahin abzuschicken. -/
example : Pflichten.anspruchGewahrt .oertlich ⟨2026, 3, 2⟩ ⟨2026, 3, 31⟩ true true .offen = .offen := by decide +kernel

/-- **Frage:** Im Burgenland verlangt nur der Einsatzleiter der Rettung, ohne Behörde, dass Sie Ihren Grund betreten lassen, und es
    ist Gefahr in Verzug. Müssen Sie das dulden?
    **Antwort:** Ja. Im Burgenland genügt bei Gefahr in Verzug die Aufforderung des Leiters des Rettungseinsatzes; Sie haben
    Anspruch auf angemessene Entschädigung; machen Sie ihn schriftlich und rasch geltend, denn im örtlichen Rettungsdienst geht er nach vier Wochen verloren. -/
example : Pflichten.duldungspflicht true false true .ja = .ja := rfl

/-- **Frage:** Ein Verein im Burgenland erfüllt alle Voraussetzungen für den allgemeinen Rettungsdienst. Muss ihn die
    Landesregierung anerkennen?
    **Antwort:** Offen. Das Burgenländer Gesetz sagt in § 5 Abs 1, er „kann“ anerkannt werden, in Abs 4, die Anerkennung sei bei
    Vorliegen der Voraussetzungen auszusprechen. -/
example : Anerkennung.musterAntrag.pruefen ⟨2025, 3, 1⟩ = .anerkennungMoeglich := rfl

/-- **Frage:** Eine Organisation des besonderen Rettungsdienstes erfüllt im Burgenland alle
    Voraussetzungen und stellt einen Antrag. Muss sie anerkannt werden?
    **Antwort:** Ja. Im Burgenland ist sie dann anzuerkennen. -/
example : Besonderer.musterAntrag.pruefen ⟨2025, 3, 1⟩ = .anzuerkennen := by decide +kernel

/-- **Frage:** Eine Burgenländer Gemeinde hat einen Vertrag mit einer anerkannten Rettungsorganisation geschlossen, aber noch keine
    Genehmigung der Landesregierung. Ist er wirksam?
    **Antwort:** Nein. Im Burgenland wird der Vertrag erst durch die Genehmigung rechtswirksam. Gegenüber der Organisation muss
    die Genehmigung außerdem auf dem Vertrag beurkundet sein. -/
example : ({ Vertraege.musterVertrag with genehmigt := false } : Vertraege.Gemeindevertrag).wirksamkeit ⟨2025, 3, 1⟩ = .unwirksam := by
  decide +kernel

/-- **Frage:** Der Rettungsvertrag einer Burgenländer Gemeinde endete am 31. Mai 2025. Ist der neue Vertrag noch rechtzeitig, wenn
    sie ihn am 2. September 2025 abschließt?
    **Antwort:** Nein. Im Burgenland hat sie drei Monate; der 31. August 2025 war ein Sonntag, also genügte noch der
    1. September. Verboten ist der spätere Abschluss damit nicht; was bei Versäumung gilt, sagt das Gesetz nicht. -/
example : Vertraege.neuerVertragRechtzeitig ⟨2025, 5, 31⟩ ⟨2025, 9, 2⟩ = .nein := by decide +kernel

/-- **Frage:** Wird der Burgenländer Rettungsbeitrag je Einwohner am 2. Jänner 2027 nach dem Gesetz mit dem Verbraucherpreisindex
    angepasst?
    **Antwort:** Nein. Seit 23. Dezember 2026 ist er im Burgenland nur mehr ein Fixbetrag je Einwohner, ohne Indexierung. Ob eine geltende Verordnung selbst eine Anpassung vorsieht,
    steht in der Verordnung. -/
example : Beitrag.indexiert ⟨2027, 1, 2⟩ = some false := by decide +kernel

/-- **Frage:** Darf die Burgenländer Landesregierung den Rettungsbeitrag für 2026 noch im März 2026 rückwirkend festsetzen?
    **Antwort:** Ja. Im Burgenland kann die Verordnung für das laufende Kalenderjahr auch rückwirkend erlassen werden. -/
example : Beitrag.rueckwirkendZulaessig ⟨2026, 3, 1⟩ 2026 = .ja := by decide +kernel

/-- **Frage:** Darf sie im März 2026 auch den Beitrag für 2025 rückwirkend festsetzen?
    **Antwort:** Offen. Das Gesetz nennt für das Burgenland nur das laufende Kalenderjahr und sagt zu früheren Jahren nichts. -/
example : Beitrag.rueckwirkendZulaessig ⟨2026, 3, 1⟩ 2025 = .offen := by decide +kernel

end AustrianLawLean.Fragen.RettungsdienstBurgenland
