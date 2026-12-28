import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Tiroler Kinderbildungs- und Kinderbetreuungsgesetz: Suspendierung, Aufenthaltsdauer, Eltern und Aufsicht (§§ 24, 25, 27, 36)

Wortlaut aus dem RIS, Fassung vom 27. Dezember 2026 (Gesetzesnummer 20000439), CC BY 4.0.

§ 24, Dokumentnummer LTI40029289:

„Der Erhalter kann nach Rücksprache mit der Leitung (§ 30) schriftlich die Suspendierung eines Kindes vom Besuch
der Kinderbetreuungseinrichtung für jenen Zeitraum aussprechen, in dem eine Eigen- oder Fremdgefährdung dieses
Kindes oder anderer sich regelmäßig in der Kinderbetreuungseinrichtung aufhaltender Personen vorliegt.“

„Der Erhalter hat die Suspendierung auf Verlangen der Eltern schriftlich zu begründen und diese Begründung der
Aufsichtsbehörde zur Kenntnis zu bringen.“

§ 25, Dokumentnummer LTI40029290:

„Die wöchentliche Aufenthaltsdauer eines Kindes in einer Kinderbetreuungseinrichtung darf jenen Zeitraum nicht
übersteigen, der erforderlich ist, um eine Vollbeschäftigung beider Eltern im Ausmaß von 40 Stunden pro Woche zu
ermöglichen.“

„Der Erhalter hat mit den Eltern zu vereinbaren, dass ihr Kind insgesamt mindestens fünf Wochen pro
Kinderbetreuungsjahr, davon mindestens zwei Wochen durchgehend, außerhalb der Kinderbetreuungseinrichtung betreut
wird.“

§ 27, Dokumentnummer LTI40047736:

„Jede gruppenführende pädagogische Fachkraft (§ 29 Abs. 2) hat mindestens zwei Mal im Jahr Elternversammlungen für
die von ihr geführte Kinderbetreuungsgruppe durchzuführen. Der Termin der Elternversammlung ist den Eltern
zumindest zwei Wochen im Voraus anzukündigen und dem Erhalter mitzuteilen. Die erste Elternversammlung ist
innerhalb der ersten vier Wochen des Kindergartenjahres durchzuführen.“

„Die Hälfte der Eltern jener Kinder, die eine Kinderbetreuungsgruppe besuchen, hat das Recht, die Einberufung
einer Elternversammlung binnen 14 Tagen zu verlangen.“

„Ein Elternbeirat ist einzusetzen, wenn sich die Mehrheit der bei der Elternversammlung anwesenden Eltern dafür
ausspricht. Zu diesem Zweck haben die Eltern aus ihrer Mitte drei Vertreter in den Elternbeirat zu wählen.“

„Jede gruppenführende pädagogische Fachkraft hat den Eltern jedes betreuten Kindes mindestens einmal jährlich ein
Entwicklungsgespräch anzubieten“

§ 36 Abs 1 und 2, Dokumentnummer LTI40052626:

„Die Aufsichtspflicht des Personals beginnt mit der Übernahme des Kindes. Sie endet bei nicht schulpflichtigen
Kindern mit der Übergabe an die Eltern oder an Personen, die von den Eltern zur Übernahme des Kindes bevollmächtigt
wurden. Bei schulpflichtigen Kindern endet die Aufsichtspflicht nach Verlassen der Kinderbetreuungseinrichtung.“

„Die Betreuungspersonen haben dem Kinder- und Jugendhilfeträger den Verdacht der Vernachlässigung, der
Misshandlung oder des sexuellen Missbrauchs von Kindern, die in der Kinderbetreuungseinrichtung betreut werden,
unverzüglich zu melden.“

## Geltungsbeginn

§ 24 und § 25 gelten in diesen Fassungen seit 1. September 2010, § 27 seit 1. September 2022, § 36 seit
1. September 2025. Die Funktionen rechnen mit dem Recht am 27. Dezember 2026; frühere Fassungen sind nicht
verglichen.

## Rechtsprechung

Gesucht am 27. Dezember 2026 in den Entscheidungstexten (`ris.py judikatur`, Suchworte ‚Kinderbetreuungsgesetz UND
Tirol‘): LVwG 16 Treffer, VwGH 2, VfGH und ordentliche Gerichte keiner. Die Treffer sind nach Normenangabe und Auszügen
gesichtet, die Erwägungen nur bei der folgenden Entscheidung gelesen.

LVwG Tirol 29. September 2022, LVwG-2022/32/2418-1 (ECLI:AT:LVWGTI:2022:LVwG.2022.32.2418.1): § 24 gibt
keinen Anspruch auf einen Bescheid über die Suspendierung. Vorgesehen sind die Begründung auf Verlangen und die
Unterrichtung der Aufsichtsbehörde; ein Recht der Eltern auf deren Tätigwerden besteht danach nicht. Die Funktionen
bilden diesen Rechtsschutz nicht ab.

## Lesart

* **Wochen.** Fünf und zwei Wochen sind 35 und 14 Kalendertage, die ‚außerhalb‘ der Einrichtung verbracht werden.
* **Erste vier Wochen:** bis einschließlich des 28. Tages ab Beginn des Kindergartenjahres, ohne Verschiebung, wenn
  er ein freier Tag ist; die Leitung kann den Termin selbst wählen.
* **Hälfte und Mehrheit:** Die Hälfte ist erreicht, wenn das Doppelte der Verlangenden die Zahl der Eltern erreicht;
  die Mehrheit, wenn das Doppelte der Zustimmenden die Zahl der Anwesenden übersteigt.
* **Eltern** zählen hier als Köpfe; ob je Kind oder je Elternteil, sagt der Text nicht und bleibt Eingabe.

## Befunde

* **Suspendierung nur, solange die Gefahr besteht.** Ohne Gefährdung an einem Tag trägt § 24 die Suspendierung an
  diesem Tag nicht (`suspendierung_ohne_gefahr`). Der Text nimmt besuchspflichtige Kinder nicht aus (anders als die
  Verweigerung der Aufnahme, § 22e Abs 6).

## Nicht modelliert

* § 1 Abs 2 (Ausnahmen vom Geltungsbereich, etwa Praxiskindergärten, der Betreuungsteil ganztägiger Schulen,
  Schülerheime): Vorausgesetzt ist eine Einrichtung, für die das Gesetz gilt.
* § 23: Satz 1 (Einrichtungsordnung, ‚kann‘) und die Pflicht des Satzes 2, sie den Eltern bei der Anmeldung zur
  Kenntnis zu bringen und auf Wunsch auszuhändigen.
* § 24 Abs 2 (Begründung auf Verlangen), § 25 Abs 3 (Anwesenheitsaufzeichnungen).
* § 27 Abs 2 und 5 (Vorbringen der Eltern, Behandlung der Vorschläge); in Abs 3 die Zeit ‚binnen 14 Tagen‘, die sich
  auf das Verlangen oder auf die Einberufung beziehen kann; in Abs 4 das Ersatzmitglied.
* § 36 Abs 1 Satz 1 (Aufsicht während des Besuchs, Beginn mit der Übernahme), Abs 2 (Meldung eines Verdachts an den
  Kinder- und Jugendhilfeträger) und Abs 3 (Verschwiegenheit).
* Was eine Gefährdung ist: Wertung. Wie lange für eine Vollbeschäftigung beider Eltern erforderlich ist: Eingabe
  (Arbeits- und Wegzeit nennt das Gesetz nicht).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 24, 25, 27, 36 TKBG (Tirol): Suspendierung, Aufenthaltsdauer und Zeit außerhalb, Elternversammlung, Aufsicht | `suspendierung_ohne_gefahr`, `ausserhalb_grenzen`

namespace AustrianLawLean.TKBG.Besuch

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- @key 20000439/p24/abs1
    @nicht-modelliert 20000439/p24/abs2: Pflicht zur schriftlichen Begründung auf Verlangen; Verfahren ohne Zahl oder
    Frist.
    § 24 Abs 1: Trägt die Suspendierung an einem Tag? Gefährdung an diesem Tag, Rücksprache mit der Leitung und
    Schriftform. -/
def suspendierungGedeckt (ruecksprache schriftlich : Bool) (gefaehrdung : Wertung) : Wertung :=
  if ruecksprache && schriftlich then gefaehrdung else .nein

/-- @key 20000439/p25/abs1
    § 25 Abs 1: Überschreitet die wöchentliche Aufenthaltsdauer die für eine Vollbeschäftigung beider Eltern
    erforderliche? Beide in Minuten; die erforderliche ist Eingabe. -/
def aufenthaltZulaessig (minuten erforderlich : Nat) : Bool := decide (minuten ≤ erforderlich)

/-- @key 20000439/p25/abs2
    @nicht-modelliert 20000439/p25/abs3: Aufzeichnungen der Leitung über An- und Abwesenheit.
    § 25 Abs 2: Die vereinbarten Zeiten außerhalb der Einrichtung, je Block in Kalendertagen: insgesamt mindestens 35,
    davon ein Block von mindestens 14. -/
def ausserhalbGenuegt (bloecke : List Nat) : Bool :=
  decide (35 ≤ bloecke.sum) && bloecke.any (fun n => decide (14 ≤ n))

/-- @key 20000439/p27/abs1/satz1
    § 27 Abs 1: mindestens zwei Elternversammlungen im Jahr. -/
def versammlungenGenuegen (anzahl : Nat) : Bool := decide (2 ≤ anzahl)

/-- § 27 in der gelesenen Fassung (ab 1. September 2022); frühere Daten werden nicht gezählt. -/
def zaehlbarAb : Datum := ⟨2022, 9, 1⟩

/-- @key 20000439/p27/abs1/satz2
    Ankündigung mindestens zwei Wochen im Voraus. `none` für eine Ankündigung vor dem 1. September 2022. -/
def ankuendigungRechtzeitig (angekuendigt termin : Datum) : Option Bool :=
  if Datum.lt angekuendigt zaehlbarAb then none
  else some (decide (angekuendigt.toTag + 14 ≤ termin.toTag))

/-- @key 20000439/p27/abs1/satz3
    Die erste Versammlung innerhalb der ersten vier Wochen ab `beginn` (Lesart: 28 Tage). `none` für einen Beginn vor
    dem 1. September 2022. -/
def ersteRechtzeitig (beginn termin : Datum) : Option Bool :=
  if Datum.lt beginn zaehlbarAb then none
  else some (decide (beginn.toTag ≤ termin.toTag ∧ termin.toTag < beginn.toTag + 28))

/-- @key 20000439/p27/abs3
    § 27 Abs 3: Recht, die Einberufung zu verlangen: die Hälfte der Eltern. Mehr Verlangende als Eltern sind
    eine unmögliche Eingabe (`false`). -/
def einberufungVerlangbar (verlangende eltern : Nat) : Bool :=
  decide (0 < eltern ∧ eltern ≤ 2 * verlangende ∧ verlangende ≤ eltern)

/-- @key 20000439/p27/abs4/satz1
    § 27 Abs 4: Elternbeirat einzusetzen bei Mehrheit der Anwesenden; dann drei Vertreter. Mehr Zustimmende als
    Anwesende sind eine unmögliche Eingabe (`false`). -/
def beiratEinzusetzen (dafuer anwesend : Nat) : Bool := decide (anwesend < 2 * dafuer ∧ dafuer ≤ anwesend)

/-- @key 20000439/p27/abs4/satz2
    @nicht-modelliert 20000439/p27/abs2: Recht, in der Versammlung Vorstellungen einzubringen.
    @nicht-modelliert 20000439/p27/abs4/satz3: Ersatzmitglied, ‚kann‘.
    @nicht-modelliert 20000439/p27/abs5: Vorschläge des Beirats und ihre Behandlung.
    § 27 Abs 4 Satz 2: Die Eltern wählen drei Vertreter. -/
def beiratBesetzt (gewaehlt : Nat) : Bool := gewaehlt == 3

/-- @key 20000439/p27/abs6
    § 27 Abs 6: Wurde das jährliche Entwicklungsgespräch angeboten? -/
def gespraecheGenuegen (angebote : Nat) : Bool := decide (1 ≤ angebote)

/-- Wem ein Kind übergeben wird; `keine`, wenn es niemandem übergeben wird. -/
inductive Uebergabe where
  | anEltern
  | anBevollmaechtigte
  | anAndere
  | keine
  deriving DecidableEq, Repr

/-- @key 20000439/p36/abs1/satz3-4
    @nicht-modelliert 20000439/p36/abs1/satz1-2: Aufsicht während des Besuchs ab der Übernahme, Wertung des Besuchs.
    @nicht-modelliert 20000439/p36/abs2: Meldepflicht bei Verdacht; Tatfrage ohne Zahl oder Frist.
    @nicht-modelliert 20000439/p36/abs3: Verschwiegenheit.
    § 36 Abs 1: Ist die Aufsichtspflicht beendet? Für Schulpflichtige mit dem Verlassen der Einrichtung (`verlaesst`), auch
    wenn das Kind dabei übergeben wird; eine Übergabe in der Einrichtung beendet sie nicht. Sonst mit der Übergabe an
    Eltern oder Bevollmächtigte. -/
def aufsichtBeendet (schulpflichtig verlaesst : Bool) (u : Uebergabe) : Bool :=
  if schulpflichtig then verlaesst else u == .anEltern || u == .anBevollmaechtigte

/-! ## Stichtag -/

/-- § 24 in dieser Fassung seit 1. September 2010. -/
def geltungsbeginnSuspendierung : Datum := ⟨2010, 9, 1⟩

/-- `suspendierungGedeckt` an einem Tag; vor dem 1. September 2010 `offen`. -/
def suspendierungGedecktAm (stichtag : Datum) (ruecksprache schriftlich : Bool) (gefaehrdung : Wertung) : Wertung :=
  if Datum.lt stichtag geltungsbeginnSuspendierung then .offen
  else suspendierungGedeckt ruecksprache schriftlich gefaehrdung

/-- § 36 in der gelesenen Fassung seit 1. September 2025. -/
def geltungsbeginnAufsicht : Datum := ⟨2025, 9, 1⟩

/-- `aufsichtBeendet` an einem Tag; vor dem 1. September 2025 `none` (frühere Fassung nicht verglichen). -/
def aufsichtBeendetAm (stichtag : Datum) (schulpflichtig verlaesst : Bool) (u : Uebergabe) : Option Bool :=
  if Datum.lt stichtag geltungsbeginnAufsicht then none else some (aufsichtBeendet schulpflichtig verlaesst u)

/-! ## Sätze -/

theorem suspendierung_ohne_gefahr (r s : Bool) : suspendierungGedeckt r s .nein = .nein := by
  cases r <;> cases s <;> rfl

theorem suspendierung_beispiele :
    suspendierungGedeckt true true .ja = .ja ∧ suspendierungGedeckt true true .offen = .offen ∧
      suspendierungGedeckt false true .ja = .nein ∧ suspendierungGedeckt true false .ja = .nein := by
  decide

theorem aufenthalt_beispiele_tkbg : aufenthaltZulaessig 2700 2700 = true ∧ aufenthaltZulaessig 2701 2700 = false := by
  decide

/-- 35 Tage mit einem Block von 14 genügen; 34 nicht; fünf einzelne Wochen ohne zwei durchgehende nicht. -/
theorem ausserhalb_grenzen :
    ausserhalbGenuegt [14, 21] = true ∧ ausserhalbGenuegt [14, 20] = false ∧
      ausserhalbGenuegt [7, 7, 7, 7, 7] = false ∧ ausserhalbGenuegt [35] = true ∧ ausserhalbGenuegt [13, 13, 13] = false ∧
      ausserhalbGenuegt [] = false := by
  decide

theorem versammlung_beispiele_tkbg :
    versammlungenGenuegen 2 = true ∧ versammlungenGenuegen 1 = false ∧
      ankuendigungRechtzeitig ⟨2027, 9, 1⟩ ⟨2027, 9, 15⟩ = some true ∧
      ankuendigungRechtzeitig ⟨2027, 9, 2⟩ ⟨2027, 9, 15⟩ = some false ∧
      ankuendigungRechtzeitig ⟨2022, 8, 31⟩ ⟨2022, 9, 20⟩ = none ∧
      ersteRechtzeitig ⟨2027, 9, 13⟩ ⟨2027, 10, 10⟩ = some true ∧ ersteRechtzeitig ⟨2027, 9, 13⟩ ⟨2027, 10, 11⟩ = some false ∧
      ersteRechtzeitig ⟨2027, 9, 13⟩ ⟨2027, 9, 12⟩ = some false ∧ ersteRechtzeitig ⟨2022, 8, 31⟩ ⟨2022, 9, 12⟩ = none := by
  decide +kernel

theorem eltern_beispiele :
    einberufungVerlangbar 10 20 = true ∧ einberufungVerlangbar 9 20 = false ∧ einberufungVerlangbar 11 21 = true ∧
      einberufungVerlangbar 10 21 = false ∧ einberufungVerlangbar 0 0 = false ∧
      beiratEinzusetzen 6 11 = true ∧ beiratEinzusetzen 5 10 = false ∧ beiratBesetzt 3 = true ∧ beiratBesetzt 2 = false ∧ beiratBesetzt 4 = false ∧
      gespraecheGenuegen 1 = true ∧ gespraecheGenuegen 0 = false := by
  decide

/-- Für nicht schulpflichtige Kinder zählt nur die Übergabe, für schulpflichtige nur das Verlassen, auch wenn die Eltern
    sie dabei abholen. -/
theorem aufsicht_beispiele_tkbg :
    aufsichtBeendet false false .anEltern = true ∧ aufsichtBeendet false false .anBevollmaechtigte = true ∧
      aufsichtBeendet false true .anAndere = false ∧ aufsichtBeendet false true .keine = false ∧
      aufsichtBeendet true true .keine = true ∧ aufsichtBeendet true true .anEltern = true ∧
      aufsichtBeendet true false .anEltern = false ∧ aufsichtBeendet true false .keine = false := by
  decide

/-- Für nicht schulpflichtige Kinder ist das Verlassen ohne Bedeutung. -/
theorem aufsicht_ohne_schulpflicht (v : Bool) (u : Uebergabe) :
    aufsichtBeendet false v u = aufsichtBeendet false false u := rfl

theorem stichtag_grenzen_tkbg_besuch :
    suspendierungGedecktAm ⟨2010, 8, 31⟩ true true .ja = .offen ∧ suspendierungGedecktAm ⟨2010, 9, 1⟩ true true .ja = .ja ∧
      aufsichtBeendetAm ⟨2025, 8, 31⟩ false false .anEltern = none ∧
      aufsichtBeendetAm ⟨2025, 9, 1⟩ false false .anEltern = some true ∧
      aufsichtBeendetAm ⟨2025, 9, 1⟩ true true .keine = some true ∧
      aufsichtBeendetAm ⟨2025, 9, 1⟩ true false .anEltern = some false := by
  decide

end AustrianLawLean.TKBG.Besuch
