import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.DatumZurueck
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Oö. LVBG: Karenzurlaub zur Pflege eines behinderten Kindes oder pflegebedürftiger Angehöriger (§ 49)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Oberösterreich, Oö. Landes-Vertragsbedienstetengesetz, Gesetzesnummer `10000420`, abgerufen am
28. Dezember 2026, CC BY 4.0. § 49 (`LOO40011662`, seit 1. Dezember 2011). § 50 Abs 2 (nahe Angehörige, `LOO40024132`,
seit 1. August 2022; gleicher Wortlaut wie die Fassung von 2012) und § 73a (`LOO40012349`, seit 1. Juli 2012).

Zitate:
* **§ 49 Abs 1**: „längstens jedoch bis zur Vollendung des 40. Lebensjahres des Kindes.“
* **§ 49 Abs 1a**: „mit Anspruch auf Pflegegeld zumindest der Stufe 3“
* **§ 49 Abs 3**: „spätestens zwei Monate vor dem gewollten Wirksamkeitsbeginn zu stellen.“
* **§ 49 Abs 5**: „Sie wird aber mit dem Tag des Wiederantrittes des Dienstes zur Hälfte für die Vorrückung wirksam.“

## Geltungsbeginn

Die Anspruchs- und Fristfunktionen nehmen den Stichtag (Beginn des Karenzurlaubs, Tag des Antrags bzw. Wegfall) und geben vor
dem 1. Dezember 2011 `none`.

## Rechtsprechung

Abgefragt am 28. 12. 2026 (‚Oö. LVBG §49‘ bei Justiz und VwGH, nur Rechtssätze, keine Entscheidungstexte): kein Treffer.

## Befunde

* **Der Anspruch für ein Kind endet mit dem 40. Geburtstag** (`vierzigster_geburtstag`); für Angehörige mit Pflegegeld kennt Abs 1a
  keine Altersgrenze.

## Lesarten

* „bis zur Vollendung des 40. Lebensjahres“: Am 40. Geburtstag besteht der Anspruch nicht mehr.
* Abs 2 sagt, wann die Arbeitskraft gänzlich beansprucht ist, je nach Abschnitt des Alters. Für Abs 1a ist die gänzliche
  Beanspruchung eine Wertung.
* Abs 2 Z 2 („wegen Schulunfähigkeit … entweder von der allgemeinen Schulpflicht befreit ist oder ständiger persönlicher Hilfe und
  Pflege bedarf“): Die Schulunfähigkeit steht vor ‚entweder‘ und gilt nach dem Satzbau für beide Alternativen. **Gegenlesart:** sie
  begründet nur die Befreiung, ein schulpflichtiges, ständig pflegebedürftiges Kind genügt auch ohne sie. Wo beide Lesarten
  auseinandergehen, sagt das Modell `offen`.
* Abs 4 (Meldung binnen zwei Wochen): Der Fristlauf beginnt mit dem Wegfall. Welche Regel ein Fristende am Wochenende oder
  Feiertag verschiebt, sagt das Gesetz nicht; sie ist Eingabe (`regel`, etwa Art 5 EuFrÜb oder § 903 ABGB).

## Nicht modelliert

* Ob die erhöhte Familienbeihilfe und das Pflegegeld zustehen (FLAG, BPGG): Eingaben.
* § 49a (Pflegekarenz) ist eine eigene Bestimmung mit anderen Voraussetzungen (`OoeLVBG.Familienfreistellung`); dieses Modul
  rechnet nur den Karenzurlaub nach § 49.
* Die COVID-19-Sonderregeln für Fristen vom Frühjahr 2020.
* @nicht-modelliert 10000420/p49/abs1/satz2: Der gemeinsame Haushalt besteht bei zeitweiliger Heilbehandlung weiter: gehört zur
  Eingabe `haushalt`.
-/

-- Modultabelle: § 49 Oö. LVBG (Karenzurlaub zur Pflege: Kind bis 40, Angehörige ab Pflegestufe 3, Antragsfrist, Anrechnung) | `vierzigster_geburtstag`, `nahe_stufe_drei`

namespace AustrianLawLean.OoeLVBG.KarenzurlaubPflege

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.DatumZurueck (monateZurueck)
open AustrianLawLean.Grundlagen.Fristende (argKalender vorangehenderWerktag Regel)

/-- § 49 Abs 2: In welchem Abschnitt das Kind ist, mit den Merkmalen des Abschnitts. -/
inductive Lebensphase where
  /-- Z 1: vor dem Alter für den Beginn der Schulpflicht; bedarf ständiger persönlicher Hilfe und Pflege. -/
  | vorSchulpflicht (staendigePflege : Wertung)
  /-- Z 2: während der Schulpflicht; wegen Schulunfähigkeit befreit oder ständig pflegebedürftig. -/
  | waehrendSchulpflicht (schulunfaehig befreit staendigePflege : Wertung)
  /-- Z 3: nach Vollendung der Schulpflicht; dauernd bettlägerig oder ständig pflegebedürftig. -/
  | nachSchulpflicht (bettlaegerig staendigePflege : Wertung)

/-- § 49 Abs 2 Z 2 in zwei Lesarten: ‚wegen Schulunfähigkeit‘ gilt für beide Alternativen, oder nur für die Befreiung. Wo sie
auseinandergehen, ist das Ergebnis `offen`. -/
def waehrendPflicht (schulunfaehig befreit staendigePflege : Wertung) : Wertung :=
  let beide := Wertung.und schulunfaehig (Wertung.oder befreit staendigePflege)
  let nurBefreiung := Wertung.oder (Wertung.und schulunfaehig befreit) staendigePflege
  if beide = nurBefreiung then beide else .offen

/-- § 49 Abs 2: gänzliche Beanspruchung der Arbeitskraft.
@key 10000420/p49/abs2 -/
def gaenzlichBeansprucht : Lebensphase → Wertung
  | .vorSchulpflicht p => p
  | .waehrendSchulpflicht u b p => waehrendPflicht u b p
  | .nachSchulpflicht b p => Wertung.oder b p

/-- Ob das Kind am Tag `tag` das 40. Lebensjahr noch nicht vollendet hat. -/
def unter40 (geburt stichtag : Datum) : Wertung :=
  Wertung.ofBool (Datum.lt stichtag (Datum.plusJahre geburt 40))

/-- § 49 Abs 1: Anspruch auf Karenzurlaub zur Pflege eines behinderten Kindes. `antrag`: Ansuchen; `haushalt`: gemeinsamer
Haushalt; `erhoehteBeihilfe`: erhöhte Familienbeihilfe nach § 8 Abs 4 FLAG.
@key 10000420/p49/abs1/satz1 -/
def anspruchKind (stichtag geburt : Datum) (antrag haushalt erhoehteBeihilfe : Wertung) (phase : Lebensphase) : Option Wertung :=
  if Datum.lt stichtag ⟨2011, 12, 1⟩ then none
  else some (Wertung.und antrag (Wertung.und haushalt (Wertung.und erhoehteBeihilfe
    (Wertung.und (gaenzlichBeansprucht phase) (unter40 geburt stichtag)))))

/-- § 50 Abs 2 (und § 73a): wer Angehöriger ist. -/
inductive Angehoeriger where
  | ehegatte | geradeLinie | geschwister | stiefWahlPflegekind | lebensgefaehrte | eingetragenerPartner | sonstiger
  deriving DecidableEq, Repr

/-- Ob die Person naher Angehöriger ist. Der eingetragene Partner vor dem 1. Juli 2012 ist `offen`.
@key 10000420/p49/abs1a -/
def nahe (stichtag : Datum) : Angehoeriger → Wertung
  | .ehegatte | .geradeLinie | .geschwister | .stiefWahlPflegekind | .lebensgefaehrte => .ja
  | .eingetragenerPartner => if Datum.lt stichtag ⟨2012, 7, 1⟩ then .offen else .ja
  | .sonstiger => .nein

/-- § 49 Abs 1a: Anspruch zur Pflege naher Angehöriger. `stufe`: Pflegegeldstufe (0 ohne Anspruch); `haeuslich`: häusliche
Umgebung; `beansprucht`: gänzliche Beanspruchung der Arbeitskraft. -/
def anspruchAngehoerige (stichtag : Datum) (antrag : Wertung) (wer : Angehoeriger) (stufe : Nat) (haeuslich beansprucht : Wertung) :
    Option Wertung :=
  if Datum.lt stichtag ⟨2011, 12, 1⟩ then none
  else some (Wertung.und antrag (Wertung.und (nahe stichtag wer) (Wertung.und (Wertung.ofBool (decide (3 ≤ stufe)))
    (Wertung.und haeuslich beansprucht))))

/-- § 49 Abs 3: ob der Antrag zwei Monate vor dem Wirksamkeitsbeginn gestellt ist. Rückwärtsfrist mit offener Verschiebung.
@key 10000420/p49/abs3 -/
def antragFristgerecht (stichtag beginn : Datum) : Option Wertung :=
  if Datum.lt stichtag ⟨2011, 12, 1⟩ then none
  else
    let letzter := monateZurueck beginn 2
    let frueh := vorangehenderWerktag (argKalender .offen) letzter.toTag
    some (if stichtag.toTag ≤ frueh then .ja else if Datum.lt letzter stichtag then .nein else .offen)

/-- § 49 Abs 4: ob die Meldung des Wegfalls einer Voraussetzung rechtzeitig ist (zwei Wochen ab dem Wegfall).
@key 10000420/p49/abs4 -/
def meldungRechtzeitig (regel : Regel) (stichtag meldung : Datum) : Option Wertung :=
  if Datum.lt stichtag ⟨2011, 12, 1⟩ then none
  else some ((regel.ende (argKalender .offen) (stichtag.toTag + 14)).rechtzeitig meldung.toTag)

/-- § 49 Abs 5 Satz 2: die für die Vorrückung beim Wiederantritt wirksame Zeit in Tagen (Hälfte). Für Rechte, die von der
Dauer des Dienstverhältnisses abhängen, zählt nichts (Satz 1).
@key 10000420/p49/abs5 -/
def fuerVorrueckung (karenzTage : Nat) : Rat := (karenzTage : Rat) / 2

/-- § 49 Abs 5 Satz 1: Für Rechte, die von der Dauer des Dienstverhältnisses abhängen, zählt die Karenz nicht: von den Tagen
seit Beginn werden die Karenztage abgezogen. -/
def dienstzeitTage (gesamtTage karenzTage : Nat) : Nat := gesamtTage - karenzTage

/-- § 49 Abs 6: vorzeitige Beendigung nur auf Antrag und nur, wenn der Grund weggefallen ist, eine Härte besteht und keine wichtigen dienstlichen
Interessen entgegenstehen; die Befugnis („kann“) führt nie zu `ja`.
@key 10000420/p49/abs6 -/
def vorzeitigBeendbar (antrag grundWeg haerte keineInteressen : Wertung) : Wertung :=
  Wertung.und antrag (Wertung.und grundWeg (Wertung.und haerte (Wertung.und keineInteressen .offen)))

/-- Muster: ein Kind, 8 Jahre alt, in der Schulpflicht, schulunfähig und befreit. -/
def musterPhase : Lebensphase := .waehrendSchulpflicht .ja .ja .nein

/-- **Die Phasen:** nur Schulunfähigkeit reicht nicht, Befreiung oder Pflege dazu (ohne Schulunfähigkeit, aber mit Pflege offen); nach der Schulpflicht reicht eines der beiden. -/
theorem karenzpflege_phasen :
    gaenzlichBeansprucht (.vorSchulpflicht .ja) = .ja ∧ gaenzlichBeansprucht (.vorSchulpflicht .nein) = .nein ∧
    gaenzlichBeansprucht musterPhase = .ja ∧ gaenzlichBeansprucht (.waehrendSchulpflicht .ja .nein .nein) = .nein ∧
    gaenzlichBeansprucht (.waehrendSchulpflicht .nein .ja .ja) = .offen ∧
    gaenzlichBeansprucht (.waehrendSchulpflicht .nein .ja .nein) = .nein ∧
    gaenzlichBeansprucht (.nachSchulpflicht .nein .ja) = .ja ∧ gaenzlichBeansprucht (.nachSchulpflicht .nein .nein) = .nein := by
  decide

/-- **Die Grenze von 40:** geboren am 1. März 1987, am 28. Februar 2027 noch, am 1. März 2027 nicht mehr. -/
theorem vierzigster_geburtstag :
    anspruchKind ⟨2027, 2, 28⟩ ⟨1987, 3, 1⟩ .ja .ja .ja (.nachSchulpflicht .ja .nein) = some .ja ∧
    anspruchKind ⟨2027, 3, 1⟩ ⟨1987, 3, 1⟩ .ja .ja .ja (.nachSchulpflicht .ja .nein) = some .nein ∧
    unter40 ⟨1988, 2, 29⟩ ⟨2028, 2, 28⟩ = .ja ∧ unter40 ⟨1988, 2, 29⟩ ⟨2028, 2, 29⟩ = .nein ∧
    unter40 ⟨1984, 2, 29⟩ ⟨2024, 2, 29⟩ = .nein ∧ unter40 ⟨1984, 2, 29⟩ ⟨2024, 2, 28⟩ = .ja := by decide

/-- **Ohne eine Voraussetzung kein Anspruch**, mit offener bleibt er offen. -/
theorem kind_voraussetzungen :
    anspruchKind ⟨2026, 1, 1⟩ ⟨2018, 5, 1⟩ .ja .ja .ja musterPhase = some .ja ∧
    anspruchKind ⟨2026, 1, 1⟩ ⟨2018, 5, 1⟩ .nein .ja .ja musterPhase = some .nein ∧
    anspruchKind ⟨2026, 1, 1⟩ ⟨2018, 5, 1⟩ .ja .nein .ja musterPhase = some .nein ∧
    anspruchKind ⟨2026, 1, 1⟩ ⟨2018, 5, 1⟩ .ja .ja .nein musterPhase = some .nein ∧
    anspruchKind ⟨2026, 1, 1⟩ ⟨2018, 5, 1⟩ .ja .offen .ja musterPhase = some .offen ∧
    anspruchKind ⟨2011, 11, 30⟩ ⟨2008, 5, 1⟩ .ja .ja .ja musterPhase = none := by decide

/-- **Pflegestufe 3** ist die Untergrenze, und nur nahe Angehörige zählen. -/
theorem nahe_stufe_drei :
    anspruchAngehoerige ⟨2026, 1, 1⟩ .ja .geschwister 3 .ja .ja = some .ja ∧
    anspruchAngehoerige ⟨2026, 1, 1⟩ .ja .geschwister 2 .ja .ja = some .nein ∧
    anspruchAngehoerige ⟨2026, 1, 1⟩ .ja .sonstiger 7 .ja .ja = some .nein ∧
    anspruchAngehoerige ⟨2026, 1, 1⟩ .ja .lebensgefaehrte 4 .nein .ja = some .nein ∧
    anspruchAngehoerige ⟨2012, 6, 30⟩ .ja .eingetragenerPartner 4 .ja .ja = some .offen ∧
    anspruchAngehoerige ⟨2012, 7, 1⟩ .ja .eingetragenerPartner 4 .ja .ja = some .ja := by decide

/-- **Der Stufe nach:** was mit Stufe `s` zusteht, steht auch mit jeder höheren zu. -/
theorem pflegestufe_monoton_ooe (t : Datum) (a w : Wertung) (x : Angehoeriger) (h b : Wertung) (s s' : Nat) (hs : s ≤ s')
    (hz : anspruchAngehoerige t a x s h b = some w) (hw : w = .ja) : anspruchAngehoerige t a x s' h b = some .ja := by
  unfold anspruchAngehoerige at hz ⊢
  subst hw
  split at hz
  · cases hz
  next ht =>
    simp only [ht]
    by_cases h3 : 3 ≤ s
    · have h3' : 3 ≤ s' := by omega
      simpa [h3, h3'] using hz
    · simp [h3, Wertung.ofBool] at hz
      cases a <;> cases h' : nahe t x <;> simp_all [Wertung.und]

example : anspruchAngehoerige ⟨2026, 1, 1⟩ .ja .ehegatte 5 .ja .ja = some .ja :=
  pflegestufe_monoton_ooe _ _ .ja _ _ _ 3 5 (by omega) (by decide) rfl

/-- **Antrag zwei Monate davor**, zum Beispiel für den 1. September 2027 bis 1. Juli 2027 (Donnerstag). -/
theorem karenzpflege_antragsfrist :
    antragFristgerecht ⟨2027, 7, 1⟩ ⟨2027, 9, 1⟩ = some .ja ∧
    antragFristgerecht ⟨2027, 7, 2⟩ ⟨2027, 9, 1⟩ = some .nein ∧
    antragFristgerecht ⟨2027, 8, 1⟩ ⟨2027, 10, 1⟩ = some .offen := by decide +kernel

/-- **Meldung binnen zwei Wochen:** Wegfall am Montag, 1. März 2027: rechtzeitig am 15. März, verspätet am 16. März. Wegfall am
Samstag, 6. März: Das Ende am Samstag, 20. März, rückt nach Art 5 EuFrÜb auf Montag, 22. März; nach § 903 ABGB (Samstag ist
Werktag) bleibt es stehen. -/
theorem karenzpflege_meldefrist :
    meldungRechtzeitig .art5 ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ = some .ja ∧
    meldungRechtzeitig .art5 ⟨2027, 3, 1⟩ ⟨2027, 3, 16⟩ = some .nein ∧
    meldungRechtzeitig .art5 ⟨2027, 3, 6⟩ ⟨2027, 3, 22⟩ = some .ja ∧
    meldungRechtzeitig .art5 ⟨2027, 3, 6⟩ ⟨2027, 3, 23⟩ = some .nein ∧
    meldungRechtzeitig .abgb903 ⟨2027, 3, 6⟩ ⟨2027, 3, 20⟩ = some .ja ∧
    meldungRechtzeitig .abgb903 ⟨2027, 3, 6⟩ ⟨2027, 3, 22⟩ = some .nein := by decide +kernel

/-- **Die Hälfte für die Vorrückung, nichts für dienstzeitabhängige Rechte:** 730 Tage Karenz in 2 000 Tagen. -/
theorem haelfte_beispiel : fuerVorrueckung 730 = 365 ∧ dienstzeitTage 2000 730 = 1270 := by
  unfold fuerVorrueckung dienstzeitTage; exact ⟨by decide +kernel, rfl⟩

/-- **Vorzeitige Beendigung:** nie zugesichert, ausgeschlossen, wenn Antrag oder eine Voraussetzung fehlt. -/
theorem vorzeitig :
    vorzeitigBeendbar .ja .ja .ja .ja = .offen ∧ vorzeitigBeendbar .nein .ja .ja .ja = .nein ∧
      vorzeitigBeendbar .ja .nein .ja .ja = .nein ∧ vorzeitigBeendbar .ja .ja .nein .ja = .nein ∧
      vorzeitigBeendbar .ja .ja .ja .nein = .nein := by decide

end AustrianLawLean.OoeLVBG.KarenzurlaubPflege
