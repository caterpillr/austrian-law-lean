import AustrianLawLean.RelKEG.Kindererziehung
import AustrianLawLean.RUG.Religionsunterricht
import AustrianLawLean.StGG.Glaube
import AustrianLawLean.StGG.Religionsgemeinschaften

/-!
# Fall 7.19: Abmeldung vom Religionsunterricht, Religionsmündigkeit und kirchliche Handlung (fiktiver Fall)

**Dieser Fall ist erfunden.** Personen, Orte und Ereignisse sind nicht echt, und es gibt keine Aktenzahl und keine Entscheidung dazu. Er zeigt nur, wie `RUG.Religionsunterricht` (§ 1 RUG), `RelKEG.Kindererziehung` (§§ 1, 2, 5 RelKEG), `StGG.Glaube` (Art 14 StGG)
und `StGG.Religionsgemeinschaften` (Art 15 StGG) an einem Sachverhalt zusammenspielen. Alle Wertungen unten sind **Annahmen des Falls**, keine Aussagen über die Rechtslage.

## Sachverhalt

Person A und Person B sind verheiratet und haben ein Kind C, geboren am 15. Mai 2013. C besucht eine öffentliche Mittelschule (Schulart nach § 1 Abs 1 lit a RUG, dessen RIS-Text noch „Neue Mittelschulen“ nennt; die heutige Bezeichnung „Mittelschule“ steht in § 21d SchOG: Annahme des Falls); die Familie gehört einer gesetzlich anerkannten Kirche an (Annahme, das Modell nennt keine). Am 8. September 2026 (ein Dienstag), zu Beginn des Schuljahres (Annahme), meldet A das Kind C
schriftlich vom Religionsunterricht ab. B ist dagegen und stimmt nicht zu. C, damals 13 Jahre alt (13 Jahre, 3 Monate, 24 Tage), möchte weiter teilnehmen.

Varianten: (B) B stimmt der Abmeldung zu. (C) A und B sind geschieden; es besteht keine Ehe mehr. (D) C will mit 14 selbst abmelden: am Tag vor dem 14. Geburtstag (Freitag, 14. Mai 2027), am Geburtstag (Samstag, 15. Mai 2027), am Tag danach (Sonntag, 16. Mai 2027). **Annahme der Variante:** Die Abmeldung gilt jeweils als „zu Beginn eines Schuljahres“ (der Wortlaut nennt keine Frist, siehe `RUG.Religionsunterricht`); der Mai liegt allerdings am Ende des Schuljahres, und zu Beginn des nächsten (Herbst 2027) wäre C schon 14 Jahre und mehr als drei Monate alt, die Lücke am Geburtstag träte nicht auf. Die Variante prüft nur die Tagesgrenze.
(E) A will C zu einer kirchlichen Feier mitnehmen und notfalls zwingen: C ist 13, später 14. (F) C will nach dem 14. Geburtstag über das Bekenntnis selbst entscheiden.

Ist die Abmeldung wirksam, und wer entscheidet über das Bekenntnis?

## Was der Fall zeigt

* **Haupt: ohne Zustimmung (`haupt_ohne_zustimmung`):** Während bestehender Ehe kann kein Elternteil ohne die Zustimmung des anderen bestimmen, dass das Kind vom Religionsunterricht abgemeldet wird (§ 2 Abs 2 RelKEG): Das Modell behandelt die Abmeldung durch A allein als nicht wirksam, C bleibt im Pflichtgegenstand (§ 1 Abs 1 RUG). Das ist ein **Schluss** des Modells (wie die Schule eine solche Abmeldung behandelt, regelt das RUG nicht; keine Entscheidung dazu gefunden).
  Für die Eltern berechtigt ist C (13) nach § 1 Abs 2 RUG, weil das 14. Lebensjahr noch nicht vollendet ist.
* **Mit Zustimmung, geschieden (`variante_zustimmung`, `variante_geschieden`):** Stimmt B zu, steht § 2 Abs 2 nicht entgegen: C ist abgemeldet. Besteht keine Ehe mehr, erfasst § 2 Abs 2 den Fall nicht (Ausgang „nicht erfasst“, nicht „erlaubt“); nach RUG und RelKEG
  steht dann nichts entgegen. Die Obsorge nach dem ABGB, die jetzt den Ausschlag geben könnte, ist nicht modelliert.
* **Der 14. Geburtstag (`variante_geburtstag`):** Am Tag vor dem Geburtstag melden die Eltern ab (eine Abmeldung durch C wäre unwirksam), am Geburtstag ist offen, wer abmelden kann („noch nicht vollendet“ gegenüber „über 14 Jahren“, Lesart), am Tag danach meldet C selbst ab. Nach VwGH 84/03/0354 (Rechtsverlust erst mit Ende des Geburtstags, `Grundlagen/Lebensalter.lean`) gäbe es diese Lücke nicht; ob das für § 1 Abs 2 RUG gilt, ist offen.
* **Religionsmündigkeit (`variante_religionsmuendig`):** Ab dem 14. Geburtstag entscheidet C über das Bekenntnis (§ 5 Satz 1 RelKEG); in der Lesart „ab Geburtstag“ (§ 903 Satz 1 ABGB) gilt das schon am 15. Mai 2027, am Tag davor noch nicht. Mit 12 darf C nicht gegen den Willen in einem anderen Bekenntnis erzogen werden (§ 5 Satz 2),
  mit 10 ist C anzuhören, und zwar im gerichtlichen Verfahren (§ 2 Abs 3 nach verweigerter Zustimmung, vor der Genehmigung nach § 3 Abs 2), nicht schon bei jeder Bestimmung der Eltern (`kind_grenzen`).
* **Kirchliche Handlung (`variante_zwang`):** Mit 13 ist offen, ob A C zu einer kirchlichen Handlung zwingen darf (Art 14 Satz 3 StGG: „in sofern er nicht der … Gewalt eines Anderen untersteht“); mit 14 untersteht C in der Religionsfrage keiner gesetzlichen Vertretung mehr (OGH RS0048112, **Schluss** des Modells): Der Zwang wäre unzulässig.
* **Anerkennung (`anerkannt_offen`):** Ob die Kirche gesetzlich anerkannt ist, ist hier angenommen; ohne diese Annahme (`offen`) bleibt schon die Frage, ob der Religionsunterricht Pflichtgegenstand ist, offen.

## Verwendete Normen

RIS, 11. Dezember 2026, CC BY 4.0. Wortlaut und Rechtsprechung stehen in den Modulen `RUG/Religionsunterricht.lean` (§ 1 RUG, `NOR40138480`), `RelKEG/Kindererziehung.lean` (§§ 1 bis 7 RelKEG, `NOR12121507`, `NOR12121494`, `NOR12121495`, `NOR12121496`, `NOR12121497`, `NOR12121498`, `NOR12121499`),
`StGG/Glaube.lean` (Art 14 StGG, `NOR12000054`) und `StGG/Religionsgemeinschaften.lean` (Art 15 StGG, `NOR12000055`). Judikatur (in den Modulen zitiert): OGH RS0048112, RS0048000, RS0133347; VfGH B1168/2012.

## Nicht modelliert

* Die Obsorge nach dem ABGB, das gerichtliche Verfahren nach § 2 Abs 3 RelKEG, das Gespräch mit C und der Maßstab „Zwecke der Erziehung“, die Frist „zu Beginn eines jeden Schuljahres“ im Einzelnen und die Frage, ob der Pflichtgegenstand selbst mit Art 9 EMRK vereinbar ist.
* Ob die Wertungen (Anerkennung der Kirche, „Beginn“ des Schuljahres, kirchliche Handlung) tatsächlich vorliegen: Annahmen des Falls.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.AbmeldungReligionsunterricht

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.RelKEG.Kindererziehung
open AustrianLawLean.RUG.Religionsunterricht

/-- Geburtstag von C. -/
def geburtC : Datum := ⟨2013, 5, 15⟩

/-- Tag der Abmeldung durch A (Annahme: zu Beginn des Schuljahres). -/
def tagAbmeldung : Datum := ⟨2026, 9, 8⟩

/-- Die Abmeldung durch A: schriftlich, zu Beginn des Schuljahres (Annahme), mit dem Ergebnis von § 2 Abs 2 RelKEG für die Ehe und die Zustimmung des anderen Elternteils. -/
def abmeldungA (bestehendeEhe zugestimmt : Bool) : Abmeldung :=
  { von := .eltern, schriftlich := true, zuBeginnDesSchuljahres := .ja,
    zustimmung := zustimmung bestehendeEhe .abmeldungReligionsunterricht zugestimmt }

/-- Haupt: A und B sind verheiratet, B stimmt nicht zu: Die Abmeldung ist nicht wirksam, C (13) bleibt im Pflichtgegenstand; berechtigt wären die Eltern. -/
theorem haupt_ohne_zustimmung :
    abmelder geburtC tagAbmeldung = .eltern ∧
    teilnahme .abs1 .ja (some (abmeldungA true false)) (abmelder geburtC tagAbmeldung) = .pflichtgegenstand := by
  decide

/-- Variante B: B stimmt zu, § 2 Abs 2 steht nicht entgegen. -/
theorem variante_zustimmung :
    teilnahme .abs1 .ja (some (abmeldungA true true)) (abmelder geburtC tagAbmeldung) = .abgemeldet := by
  decide

/-- Variante C: A und B sind geschieden. Nach RUG und RelKEG steht nichts entgegen (§ 2 Abs 2 RelKEG nicht erfasst, nicht „erlaubt“; die ABGB-Obsorge ist nicht modelliert). -/
theorem variante_geschieden :
    zustimmung false .abmeldungReligionsunterricht false = .nichtErfasst ∧
    teilnahme .abs1 .ja (some (abmeldungA false false)) (abmelder geburtC tagAbmeldung) = .abgemeldet := by
  decide

/-- Variante D: C meldet selbst ab. Am Tag vor dem 14. Geburtstag unwirksam (berechtigt sind die Eltern), am Geburtstag offen, am Tag danach abgemeldet.
    Annahme der Variante: „zu Beginn des Schuljahres“ ist `ja`, obwohl der Mai nicht der Beginn ist (siehe Sachverhalt, Variante D); sie zeigt nur die
    Tagesgrenze, im Modell mit der Konvention `vollendetAmAnfang` (nach VwGH 84/03/0354 gäbe es die Lücke nicht). -/
theorem variante_geburtstag :
    let abmeldungC : Abmeldung := { von := .schueler, schriftlich := true, zuBeginnDesSchuljahres := .ja }
    teilnahme .abs1 .ja (some abmeldungC) (abmelder geburtC ⟨2027, 5, 14⟩) = .pflichtgegenstand ∧
    teilnahme .abs1 .ja (some abmeldungC) (abmelder geburtC ⟨2027, 5, 15⟩) = .offen ∧
    teilnahme .abs1 .ja (some abmeldungC) (abmelder geburtC ⟨2027, 5, 16⟩) = .abgemeldet := by
  decide

/-- Variante F: Religionsmündigkeit nach dem Geburtsdatum: am 14. Mai 2027 noch nicht, am 15. Mai 2027 ja; mit Einigung entscheiden bis dahin die Eltern. -/
theorem variante_religionsmuendig :
    religionsmuendigAm geburtC ⟨2027, 5, 14⟩ = false ∧ religionsmuendigAm geburtC ⟨2027, 5, 15⟩ = true ∧
    entscheider 13 { frei := .ja } = .eltern ∧ entscheider 14 { frei := .ja } = .kind := by
  decide

/-- Die Grenzen mit Geburtsdatum für C am 8. September 2026 (13 Jahre, 3 Monate): Alter für die Anhörung (ab 10) erreicht, Umerziehungsschutz (ab 12) erreicht, religionsmündig (ab 14) nein.
    Dass C im Verfahren zu hören wäre, setzt das gerichtliche Verfahren voraus (nicht modelliert). -/
theorem kind_grenzen :
    anzuhoerenAm geburtC tagAbmeldung = true ∧ umerziehungNurMitWillenAm geburtC tagAbmeldung = true ∧
    religionsmuendigAm geburtC tagAbmeldung = false := by
  decide

/-- Variante E: Zwang zu einer kirchlichen Handlung. Mit 13 offen, mit 14 unzulässig (Schluss aus RS0048112). -/
theorem variante_zwang :
    StGG.Glaube.satz3Kind 13 true .ja = .offen ∧ StGG.Glaube.satz3Kind 14 true .ja = .unzulaessig := by
  decide

/-- Ohne Annahme zur Anerkennung der Kirche (`offen`) bleibt schon die Frage nach dem Pflichtgegenstand offen; ist die Kirche nicht anerkannt (`nein`), erfasst § 1 den Fall nicht. -/
theorem anerkannt_offen :
    teilnahme .abs1 .offen none = .offen ∧ teilnahme .abs1 .nein none = .nichtErfasst ∧
    StGG.Religionsgemeinschaften.art15 .innereAngelegenheiten .offen = .offen := by
  decide

end AustrianLawLean.Faelle.AbmeldungReligionsunterricht
