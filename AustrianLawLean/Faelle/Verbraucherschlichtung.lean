import AustrianLawLean.AStG.Informationspflicht
import AustrianLawLean.AStG.Verfahren

/-!
# Fall: Die defekte Waschmaschine (fiktiver Fall)

## Sachverhalt

Eine Wienerin (Verbraucherin) kauft am 15. Oktober 2026 online bei einem Händler mit Sitz in Graz eine Waschmaschine für 649 €.
Nach wenigen Wochen ist sie defekt, der Händler lehnt die Gewährleistung am 31. Jänner 2027 schriftlich ab. Eine Einigung kommt
nicht zustande. Der Händler verwendet allgemeine Geschäftsbedingungen und hat eine Website, nennt aber weder dort noch nach dem
Scheitern der Verhandlungen eine Schlichtungsstelle und gibt nicht an, ob er an einem Verfahren teilnähme. Er hat sich nicht
verpflichtet, an Schlichtungen teilzunehmen. Die Käuferin beschwert sich am 1. Februar 2027 bei der Schlichtung für
Verbrauchergeschäfte; die Beschwerde ist an diesem Tag vollständig. Die Stelle teilt das Ergebnis am 3. Mai 2027 mit.

## Was der Fall zeigt

* **Anwendungsbereich und Stelle (`AStG.Anwendungsbereich`):** Alle Voraussetzungen des § 1 Abs 1 liegen vor, keine Ausnahme greift;
  keine Fachstelle passt, also ist die Auffangstelle zuständig (§ 4 Abs 2).
* **Teilnahme (`AStG.Verfahren.teilnahmeFrei`):** Der Händler ist nicht zur Teilnahme verpflichtet.
* **Frist (`AStG.Verfahren.ergebnislage`):** 90 Tage nach dem 1. Februar 2027 enden am 2. Mai 2027, einem Sonntag; die Mitteilung am
  3. Mai 2027 ist nach der Rechnung des Modells verspätet, wenn die Stelle nicht verlängert hat (ob sich das Ende auf den Montag
  verschiebt, sagt das Modell nicht).
* **Informationspflicht (`AStG.Informationspflicht`):** Ohne Einigung hätte der Händler auf die zuständige Stelle hinweisen und seine
  Teilnahme angeben müssen (§ 19 Abs 3); dass er das unterlassen hat, erfüllt den Tatbestand des § 29 (Geldstrafe bis 750 €, Verschulden
  und Verfolgung nicht geprüft). Ob seine Angaben in den Geschäftsbedingungen und auf der Website fehlerhaft waren, ist nicht
  Gegenstand, weil er nicht eingebunden ist.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.Verbraucherschlichtung

open AustrianLawLean.AStG

/-- Die Streitigkeit der Käuferin: Verbraucherin, Händler in Österreich, Wohnsitz Wien, entgeltlich, keine Ausnahme. -/
def streit : Anwendungsbereich.Streit :=
  { verbraucher := true, unternehmerInOesterreich := true, wohnsitz := .oesterreich, entgeltlich := true,
    gesundheitsdienstleistung := false, oeffentlicheBildung := false, kaufUnbeweglicheSache := false,
    nichtwirtschaftlichAllgemeinesInteresse := .nein }

/-- Die Lage des Händlers nach § 19: nicht eingebunden, keine Einigung, kein Hinweis, keine Angabe zur Teilnahme. -/
def haendler : Informationspflicht.Lage :=
  { anwendung := Anwendungsbereich.pruefen streit, eingebunden := false, stelleMitWebsiteAngegeben := false,
    hatWebsite := true, aufWebsite := false, hatAgb := true, inAgb := false, darstellungKlar := .offen,
    keineEinigung := true, hinweisInForm := false, teilnahmeAngegeben := false, falscheAngaben := false }

/-- **Ergebnis des Falls:** Das Gesetz ist anwendbar, die Auffangstelle zuständig, der Händler nicht zur Teilnahme verpflichtet, die
    Mitteilung vom 3. Mai 2027 ohne Verlängerung verspätet, die Hemmung der Verjährung hängt an der gehörigen Fortsetzung (`offen`),
    und der Händler hat den Tatbestand des § 29 durch das fehlende Hinweisen erfüllt. -/
theorem fall_ergebnis :
    Anwendungsbereich.pruefen streit = .anwendbar ∧
    Anwendungsbereich.zustaendige none = .verbrauchergeschaefte ∧
    Verfahren.teilnahmeFrei .unternehmer false = true ∧
    Verfahren.ergebnisfristEnde ⟨2027, 2, 1⟩ = ⟨2027, 5, 2⟩ ∧
    Verfahren.ergebnislage ⟨2027, 2, 1⟩ ⟨2027, 5, 2⟩ false .nein = .rechtzeitig ∧
    Verfahren.ergebnislage ⟨2027, 2, 1⟩ ⟨2027, 5, 3⟩ false .nein = .verspaetet ∧
    Verfahren.hemmung true true .offen = .offen ∧
    Informationspflicht.verstossW haendler = .ja := by decide +kernel

end AustrianLawLean.Faelle.Verbraucherschlichtung
