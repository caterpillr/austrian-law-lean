import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Oö. LVBG: Verbot der Geschenkannahme (§ 9a)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Oberösterreich, Oö. Landes-Vertragsbedienstetengesetz, Gesetzesnummer `10000420`, abgerufen am
28. Dezember 2026, CC BY 4.0. § 9a (`LOO40025408`, seit 1. Oktober 2024).

Zitate:
* **§ 9a Abs 1**: „im Hinblick auf ihre oder seine amtliche Stellung oder Amtsführung für sich oder eine Dritte oder einen Dritten
  ein Geschenk oder einen sonstigen Vorteil zu fordern oder anzunehmen.“
* **§ 9a Abs 2**: „Eine orts- oder landesübliche Aufmerksamkeit von geringem Wert gilt nicht als Geschenk oder sonstiger Vorteil“
* **§ 9a Abs 6**: „an deren Teilnahme ein dienstlich oder sonst sachlich gerechtfertigtes Interesse besteht“

## Geltungsbeginn

`bewerten` nimmt den Tag der Zuwendung und gibt vor dem 1. Oktober 2024 `none`: Die früheren Fassungen (`LOO40015965` ab 1. Jänner
2015 und die Fassung ab 1. August 2021) sind nicht verglichen.

## Rechtsprechung

Abgefragt am 28. 12. 2026 (‚Oö. LVBG §9a‘ bei Justiz und VwGH, nur Rechtssätze, keine Entscheidungstexte): kein Treffer.

## Befunde

* **Die Veranstaltungsausnahme des Abs 6 trägt nur mit allen Merkmalen** (`veranstaltung_alle_vier`): Teilnahmeinteresse und
  Z 1 bis 4; fehlt eines fest, trägt Abs 6 nicht (andere Ausnahmen bleiben möglich).
* **Fordern ist nie durch Abs 4 oder 6 gedeckt** (`fordern_nur_abs2_oder_7`): Beide erlauben nur das Annehmen.
* **Die Absicht einer fortlaufenden Einnahme nimmt der kleinen Aufmerksamkeit die Ausnahme** (`absicht_hebt_aufmerksamkeit_auf`).

## Lesarten

* Die Ausnahmen der Abs 2, 6 und 7 stehen nebeneinander; trägt keine, gilt das Verbot des Abs 1.
* Abs 4 („darf Ehrengeschenke entgegennehmen“) gilt für Gegenstände, die Staaten, öffentlich-rechtliche Körperschaften oder
  Traditionsinstitutionen für Verdienste oder aus Courtoisie übergeben (Abs 3); die Meldepflicht steht im Ergebnis.

## Nicht modelliert

* Die gerichtliche Strafbarkeit (§§ 304 ff StGB) und dienstrechtliche Folgen (Entlassung, § 55).
* § 9a Abs 5 (Übertragung eines geringfügigen Ehrengeschenks ins Eigentum) ist eine Befugnis des Dienstgebers: nur
  `uebertragbar`.
* @nicht-modelliert 10000420/p9a/abs4/satz3: Erfassung als Landesvermögen, Pflicht des Dienstgebers.
* @nicht-modelliert 10000420/p9a/abs4/satz4: Verwertung eingegangener Ehrengeschenke.
-/

-- Modultabelle: § 9a Oö. LVBG (Geschenkannahme, Aufmerksamkeit, Ehrengeschenk, Veranstaltung) | `veranstaltung_alle_vier`, `absicht_hebt_aufmerksamkeit_auf`

namespace AustrianLawLean.OoeLVBG.Geschenke

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung

/-- Die Merkmale des Abs 6 (Vorteil bei einer Veranstaltung). -/
structure Veranstaltung where
  /-- Teilnahmeinteresse dienstlich oder sonst sachlich gerechtfertigt. -/
  interesse : Wertung
  /-- Z 1: grundsätzlich allen Teilnehmenden gewährt. -/
  allenGewaehrt : Wertung
  /-- Z 2: üblicher Standard vergleichbarer Veranstaltungen. -/
  ueblich : Wertung
  /-- Z 3: inhaltlicher Bezug zur Veranstaltung. -/
  bezug : Wertung
  /-- Z 4: abgesehen von Z 3 kein Konnex zu einem konkreten Amtsgeschäft. -/
  keinAmtsgeschaeft : Wertung

/-- Die Merkmale des Abs 7 (Zuwendung im Auftrag, an das Land). -/
structure Auftrag where
  /-- Z 1: durch Gesetz, Verordnung, generelle Anordnung vorgesehene Zuständigkeit oder ausdrücklicher Dienstauftrag. -/
  auftrag : Wertung
  /-- Z 2: ausschließlich dem Land oder dem Rechtsträger zukommend. -/
  anLand : Wertung
  /-- Z 3: darüber hinaus kein Konnex zu einem konkreten Amtsgeschäft. -/
  keinAmtsgeschaeft : Wertung
  /-- Z 4: schon der Anschein einer Beeinflussung ausgeschlossen. -/
  keinAnschein : Wertung
  /-- Z 5: ordnungsgemäß aktenmäßig dokumentiert. -/
  dokumentiert : Wertung
  /-- Z 6: keine dienstlichen Interessen entgegen. -/
  keineInteressen : Wertung

/-- Was die oder der Bedienstete tut (Abs 1). -/
inductive Handlung where
  /-- Annehmen. -/
  | annehmen
  /-- Fordern, sich verschaffen oder versprechen lassen. -/
  | fordernOderVerschaffen
  deriving DecidableEq, Repr

/-- Eine Zuwendung an oder für die Bedienstete bzw. den Bediensteten. -/
structure Zuwendung where
  /-- Die Handlung: Die Abs 4 und 6 erlauben nur das Annehmen. -/
  handlung : Handlung
  /-- Ob sie im Hinblick auf die amtliche Stellung oder Amtsführung gefordert, angenommen, verschafft oder versprochen wird. -/
  amtsbezug : Wertung
  /-- Abs 2: orts- oder landesüblich. -/
  ortsueblich : Wertung
  /-- Abs 2: von geringem Wert. -/
  geringerWert : Wertung
  /-- Abs 2: Absicht, durch wiederkehrende Begehung eine fortlaufende Einnahme zu verschaffen. -/
  fortlaufendeEinnahme : Wertung
  /-- Abs 3: Geber ist Staat, öffentlich-rechtliche Körperschaft oder Traditionsinstitution. -/
  ehrenGeber : Wertung
  /-- Abs 3: für Verdienste oder aus Courtoisie, ein Gegenstand. -/
  ehrenAnlass : Wertung
  /-- Die Merkmale des Abs 6. -/
  veranstaltung : Veranstaltung
  /-- Die Merkmale des Abs 7. -/
  dienstauftrag : Auftrag

/-- Abs 6: alle Merkmale. -/
def veranstaltungErfuellt (v : Veranstaltung) : Wertung :=
  Wertung.und v.interesse (Wertung.und v.allenGewaehrt (Wertung.und v.ueblich (Wertung.und v.bezug v.keinAmtsgeschaeft)))

/-- Abs 7: alle sechs Merkmale. -/
def auftragErfuellt (a : Auftrag) : Wertung :=
  Wertung.und a.auftrag (Wertung.und a.anLand (Wertung.und a.keinAmtsgeschaeft
    (Wertung.und a.keinAnschein (Wertung.und a.dokumentiert a.keineInteressen))))

/-- Abs 2: kleine Aufmerksamkeit ohne Absicht fortlaufender Einnahme. -/
def aufmerksamkeit (z : Zuwendung) : Wertung :=
  Wertung.und z.ortsueblich (Wertung.und z.geringerWert (Wertung.nicht z.fortlaufendeEinnahme))

/-- Abs 3: Ehrengeschenk. -/
def ehrengeschenk (z : Zuwendung) : Wertung := Wertung.und z.ehrenGeber z.ehrenAnlass

/-- Abs 4 und 6 decken nur das Annehmen. -/
def nurAnnehmen (z : Zuwendung) : Wertung := Wertung.ofBool (z.handlung == .annehmen)

/-- § 9a Abs 1 bis 7: ob die Zuwendung **verboten** ist. `nein`, wenn kein Amtsbezug besteht (Abs 1 greift nicht; andere Regeln
bleiben unberührt) oder eine Ausnahme der Abs 2, 4, 6 oder 7 feststeht; `ja`, wenn der Amtsbezug feststeht und alle Ausnahmen
feststehend ausscheiden.
@key 10000420/p9a/abs1
@key 10000420/p9a/abs2
@key 10000420/p9a/abs3
@key 10000420/p9a/abs4/satz1
@key 10000420/p9a/abs6
@key 10000420/p9a/abs7 -/
def verboten (z : Zuwendung) : Wertung :=
  Wertung.und z.amtsbezug
    (Wertung.nicht (Wertung.oder (aufmerksamkeit z)
      (Wertung.oder (Wertung.und (nurAnnehmen z) (Wertung.oder (ehrengeschenk z) (veranstaltungErfuellt z.veranstaltung)))
        (auftragErfuellt z.dienstauftrag))))

/-- § 9a Abs 1 bis 7 ab der Fassung 1. Oktober 2024; davor `none`. -/
def bewerten (stichtag : Datum) (z : Zuwendung) : Option Wertung :=
  if Datum.lt stichtag ⟨2024, 10, 1⟩ then none else some (verboten z)

/-- § 9a Abs 4 Satz 2: Ein angenommenes Ehrengeschenk ist dem Dienstgeber unverzüglich mitzuteilen. Ohne Stichtag: gemeint ist die
Fassung ab 1. Oktober 2024, ebenso bei `uebertragbar`; für frühere Vorgänge gilt sie nicht.
@key 10000420/p9a/abs4/satz2 -/
def meldepflichtig (z : Zuwendung) : Wertung := Wertung.und (nurAnnehmen z) (ehrengeschenk z)

/-- § 9a Abs 5: Übertragung ins Eigentum nur bei geringfügigem oder symbolischem Wert, dann nach Befugnis („können“): nie `ja`.
@key 10000420/p9a/abs5 -/
def uebertragbar (z : Zuwendung) (geringfuegigOderSymbolisch : Wertung) : Wertung :=
  Wertung.und (ehrengeschenk z) (Wertung.und geringfuegigOderSymbolisch .offen)

/-- Muster: ein Kalender mit Firmenlogo eines Lieferanten, ohne Veranstaltung und ohne Auftrag. -/
def musterKalender : Zuwendung :=
  { handlung := .annehmen, amtsbezug := .ja, ortsueblich := .ja, geringerWert := .ja, fortlaufendeEinnahme := .nein,
    ehrenGeber := .nein, ehrenAnlass := .nein,
    veranstaltung := ⟨.nein, .nein, .nein, .nein, .nein⟩,
    dienstauftrag := ⟨.nein, .nein, .nein, .nein, .nein, .nein⟩ }

/-- Muster: eine Geldzuwendung eines Antragstellers. -/
def musterGeld : Zuwendung := { musterKalender with ortsueblich := .nein, geringerWert := .nein }

/-- Muster: eine Ehrengabe einer ausländischen Gemeinde. -/
def musterEhrengabe : Zuwendung := { musterGeld with ehrenGeber := .ja, ehrenAnlass := .ja }

/-- **Kalender, Geld, Ehrengabe:** der Kalender ist keine verbotene Zuwendung, das Geld ist verboten, die Ehrengabe darf
angenommen werden und ist zu melden. -/
theorem kalender_geld_ehrengabe :
    verboten musterKalender = .nein ∧ verboten musterGeld = .ja ∧ verboten musterEhrengabe = .nein ∧
      meldepflichtig musterEhrengabe = .ja ∧ meldepflichtig musterKalender = .nein := by decide

/-- **Wer fordert, kommt nur über Abs 2 oder Abs 7 heraus:** Eine geforderte Ehrengabe und ein gefordertes Buffet sind
verboten (Beispiele; allgemein `fordern_allgemein`). -/
theorem fordern_nur_abs2_oder_7 :
    verboten { musterEhrengabe with handlung := .fordernOderVerschaffen } = .ja ∧
    verboten { musterGeld with handlung := .fordernOderVerschaffen, veranstaltung := ⟨.ja, .ja, .ja, .ja, .ja⟩ } = .ja ∧
    meldepflichtig { musterEhrengabe with handlung := .fordernOderVerschaffen } = .nein := by decide

/-- **Beim Fordern zählen nur Abs 2 und Abs 7:** Für jede geforderte oder verschaffte Zuwendung fallen Ehrengeschenk (Abs 4) und
Veranstaltung (Abs 6) weg. -/
theorem fordern_allgemein (z : Zuwendung) (h : z.handlung = .fordernOderVerschaffen) :
    verboten z = Wertung.und z.amtsbezug (Wertung.nicht (Wertung.oder (aufmerksamkeit z) (auftragErfuellt z.dienstauftrag))) := by
  have hn : nurAnnehmen z = .nein := by unfold nurAnnehmen; rw [h]; rfl
  unfold verboten
  rw [hn]
  cases aufmerksamkeit z <;> cases auftragErfuellt z.dienstauftrag <;> cases ehrengeschenk z <;>
    cases veranstaltungErfuellt z.veranstaltung <;> cases z.amtsbezug <;> rfl

/-- **Ohne Amtsbezug greift Abs 1 nicht.** -/
theorem ohne_amtsbezug (z : Zuwendung) (h : z.amtsbezug = .nein) : verboten z = .nein := by
  simp [verboten, h, Wertung.und]

example : verboten { musterGeld with amtsbezug := .nein } = .nein := ohne_amtsbezug _ rfl

/-- **Wer eine fortlaufende Einnahme beabsichtigt, verliert die Ausnahme der Aufmerksamkeit.** -/
theorem absicht_hebt_aufmerksamkeit_auf (z : Zuwendung) (h : z.fortlaufendeEinnahme = .ja) : aufmerksamkeit z = .nein := by
  unfold aufmerksamkeit
  cases z.ortsueblich <;> cases z.geringerWert <;> simp [h, Wertung.und, Wertung.nicht]

example : verboten { musterKalender with fortlaufendeEinnahme := .ja } = .ja := by decide

/-- **Abs 6 trägt nur mit allen Merkmalen:** fehlt eines der vier oder das Teilnahmeinteresse fest, trägt es nicht. -/
theorem veranstaltung_alle_vier (v : Veranstaltung)
    (h : v.interesse = .nein ∨ v.allenGewaehrt = .nein ∨ v.ueblich = .nein ∨ v.bezug = .nein ∨ v.keinAmtsgeschaeft = .nein) :
    veranstaltungErfuellt v = .nein := by
  obtain ⟨a, b, c, d, e⟩ := v
  simp only at h
  unfold veranstaltungErfuellt
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> simp_all [Wertung.und]

example : veranstaltungErfuellt ⟨.ja, .ja, .ja, .ja, .nein⟩ = .nein := by decide

/-- **Ein Buffet bei einer Fachtagung** mit allen Merkmalen darf angenommen werden, ohne eines bleibt das Verbot. -/
theorem buffet :
    verboten { musterGeld with veranstaltung := ⟨.ja, .ja, .ja, .ja, .ja⟩ } = .nein ∧
    verboten { musterGeld with veranstaltung := ⟨.ja, .nein, .ja, .ja, .ja⟩ } = .ja ∧
    verboten { musterGeld with veranstaltung := ⟨.offen, .ja, .ja, .ja, .ja⟩ } = .offen := by decide

/-- **Zuwendung an das Land im Auftrag (Beispiel):** Mit allen sechs Merkmalen des Abs 7 ist sie keine verbotene Zuwendung; fehlt in
diesem Fall ein Merkmal, bleibt das Verbot. -/
theorem an_das_land :
    verboten { musterGeld with dienstauftrag := ⟨.ja, .ja, .ja, .ja, .ja, .ja⟩ } = .nein ∧
    verboten { musterGeld with dienstauftrag := ⟨.ja, .ja, .ja, .ja, .nein, .ja⟩ } = .ja := by decide

/-- **Stichtag:** am 30. September 2024 gilt die neue Fassung noch nicht, am 1. Oktober 2024 schon. -/
theorem fassungsbeginn :
    bewerten ⟨2024, 9, 30⟩ musterGeld = none ∧ bewerten ⟨2024, 10, 1⟩ musterGeld = some .ja := by decide

/-- **Übertragung ins Eigentum** ist auch bei symbolischem Wert keine Pflicht (`offen`), ohne Ehrengeschenk ausgeschlossen. -/
theorem uebertragung :
    uebertragbar musterEhrengabe .ja = .offen ∧ uebertragbar musterEhrengabe .nein = .nein ∧
      uebertragbar musterGeld .ja = .nein := by decide

end AustrianLawLean.OoeLVBG.Geschenke
