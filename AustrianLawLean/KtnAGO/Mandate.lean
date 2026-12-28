import AustrianLawLean.GemeindeOrdnung.Beschluss
import AustrianLawLean.GemeindeOrdnung.Sitzungsfristen
import AustrianLawLean.KtnAGO.Vorstand

/-!
# Kärntner Allgemeine Gemeindeordnung: Amtsperiode, erste Sitzung, Gelöbnis und Mandat

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Kärnten, Kärntner Allgemeine Gemeindeordnung - K-AGO, Gesetzesnummer 10000276, Fassung vom
28. Dezember 2026, CC BY 4.0: § 19 (`LKT40015002`, ab 8. Oktober 2020), § 20 (`LKT40015003`, ab 8. Oktober 2020), § 21
(`LKT40020348`, ab 1. September 2025), § 27 (`LKT40020349`, nur Abs 3), § 30 (`LKT40017177`, ab 1. Jänner 2023), § 31 (`LKT40009139`, ab 1. Jänner 2014), § 33
(`LKT40009140`, ab 1. Jänner 2014).

Zitate (wörtlich, Auszüge):

* **§ 19 Abs 2:** „Der Wahlabschnitt beträgt sechs Jahre, gerechnet vom letzten Wahltag der allgemeinen Gemeinderatswahlen.“
* **§ 19 Abs 4:** „Endet der Wahlabschnitt innerhalb von sechs Monaten nach Auflösung des Gemeinderates oder nach dem Inkrafttreten
  von Verordnungen gemäß § 8 und § 8a, so hat die Ausschreibung gesonderter Gemeinderatswahlen zu unterbleiben. Dies gilt nicht für
  die Auflösung des Gemeinderates gemäß § 20 Abs. 3.“
* **§ 20 Abs 2:** „Der Gemeinderat ist berechtigt, vor Ablauf des Wahlabschnittes seine Auflösung zu beschließen. Für einen solchen
  Beschluß sind mindestens zwei Drittel der Stimmen der in beschlußfähiger Anzahl Anwesenden erforderlich.“
* **§ 21 Abs 1:** „Der neugewählte Gemeinderat ist binnen vier Wochen nach der Wahl vom bisherigen Bürgermeister einzuberufen. Die
  Einberufung hat so zu erfolgen, daß der neugewählte Gemeinderat innerhalb von sechs Wochen nach der Wahl zu seiner ersten Sitzung
  zusammentreten kann. Von der Einberufung ist bis zu einer Woche nach Zustellung der Entscheidung der Landeswahlbehörde abzusehen,
  wenn ein Einspruch gegen die Wahl bei der Gemeindewahlbehörde eingebracht worden ist.“
* **§ 21 Abs 1a:** „Eine Umstellung der Reihenfolge dieser Tagesordnungspunkte ist unzulässig.“
* **§ 21 Abs 6:** „Ein Gelöbnis unter Beschränkungen oder Vorbehalten gilt als verweigert. Die Beifügung einer religiösen
  Beteuerung ist zulässig.“
* **§ 21 Abs 7:** „Eine Gemeinderatspartei kann auch aus einem Mitglied des Gemeinderates bestehen. Die Zugehörigkeit zu einer
  Gemeinderatspartei leitet sich von der Kandidatur auf demselben Wahlvorschlag ab und ist von späteren Willenserklärungen
  unabhängig.“
* **§ 30 Abs 3:** „Der Verzicht auf das Mandat ist schriftlich zu erklären und eigenhändig zu unterschreiben. Er wird mit dem
  Einlangen beim Gemeindeamt wirksam, wenn die Verzichtserklärung nicht einen späteren Zeitpunkt enthält. Dem Verzicht beigefügte
  Bedingungen sind ohne rechtliche Wirkung. Eine Verzichtserklärung kann nach ihrem Einlangen beim Gemeindeamt nicht mehr
  widerrufen werden.“
* **§ 31 Abs 1:** „Ein Mitglied des Gemeinderates ist seines Mandates für verlustig zu erklären, wenn es“ das Gelöbnis verweigert,
  die Wählbarkeit verliert (oder ein Hinderungsgrund nachträglich bekannt wird) oder lit c: „durch zwei Monate den Eintritt in den
  Gemeinderat schuldhaft verzögert hat oder es während eines ununterbrochenen Zeitraumes von zwei Monaten den Sitzungen des
  Gemeinderates oder der Ausschüsse, deren Mitglied es ist, ohne triftigen Grund ferngeblieben ist.“
* **§ 27 Abs 3:** „Der Bürgermeister hat ein Mitglied des Gemeinderates, das seine besonderen Pflichten (Abs. 2) verletzt,
  schriftlich unter Hinweis auf die Rechtsfolgen (§ 31 Abs. 1 lit. c) zum Erscheinen bei der nächsten Sitzung aufzufordern.“
* **§ 30 Abs 2:** „Das Mandat eines Mitgliedes des Gemeinderates endet durch Tod, Verzicht (Abs. 3), Nichtigerklärung der Wahl,
  Mandatsverlust oder mit dem Tag des Zusammentrittes des neugewählten Gemeinderates.“
* **§ 31 Abs 2:** „Der Gemeinderat hat den Antrag auf Mandatsverlust an den Verfassungsgerichtshof zu stellen, wenn er einen der
  Fälle des Abs. 1 für gegeben erachtet.“
* **§ 33 Abs 2:** „Ersatzmitglieder sind zu Mitgliedern des Gemeindevorstandes oder der Ausschüsse nicht wählbar.“

## Geltungsbeginn

Funktionen mit einem Stichtag oder Ereignistag antworten für Tage vor dem Beginn der gelesenen Fassung mit `none`; die übrigen
Regeln (Tagesordnung, Gelöbnis, Gemeinderatspartei, Ersatzmitglieder, Ende des Mandates) gelten nur für die gelesene Fassung. Frühere Fassungen wurden nicht verglichen.

## Rechtsprechung

Abgefragt am 28. Dezember 2026 (`ris.py judikatur`, nur Rechtssätze): ‚GdO Allg Krnt 1998‘ §§ 21, 26, 29, 30, 31 bei VfGH, VwGH
und LVwG sowie ‚K-AGO‘ §§ 19, 20, 21, 26, 29, 30, 31, 33, 34, 41, 46 bei der Justiz. Ein Treffer: VwGH 19. 9. 2023, Ro 2022/07/0006
(`ECLI:AT:VWGH:2023:RO2022070006.J03`), nennt die Gemeinderatsparteien (Fraktionen) ‚iSd § 21 Abs. 7 Krnt Allg GdO 1998‘; er
betrifft die Zusammensetzung eines Verbandsvorstandes und entscheidet keine der hier offenen Fragen.

## Lesarten

* **„Innerhalb von sechs Monaten“ (§ 19 Abs 4):** endet der Wahlabschnitt bis zum selben Monatstag sechs Monate nach der Auflösung,
  unterbleibt die gesonderte Wahl.
* **„Bis zu einer Woche nach Zustellung … abzusehen“ (§ 21 Abs 1):** Sperre bis einschließlich des siebenten Tages; ein
  Zeitablauf, an dem keine Handlung hängt, wird nicht verschoben. Ob nach einem Einspruch die vier und sechs Wochen noch laufen,
  sagt der Text nicht: `offen`.
* **Zwei Monate (§ 31 Abs 1 lit c):** Ein Zeitraum vom ersten bis zum letzten versäumten Tag ist zwei Monate lang, wenn er den
  Tag mit derselben Zahl zwei Monate später erreicht. Endet er genau einen Tag davor, ist das Ergebnis `offen`. Liegen die
  versäumten Tage näher beisammen, gilt nur dann `nein`, wenn vor Ablauf der zwei Monate wieder teilgenommen wurde.
* **Aufforderung nach § 27 Abs 3:** § 31 Abs 1 lit c nennt sie nicht als Voraussetzung, § 27 Abs 3 verlangt sie mit Hinweis auf
  diese Rechtsfolge. Ohne sie ist der Grund des Fernbleibens `offen`.
* **Verzicht:** ‚Eigenhändig unterschrieben‘ und ‚schriftlich‘ sind Tatsachen der Eingabe.

## Nicht modelliert

* § 19 Abs 1 und 3 (Wahl nach der Wahlordnung), Abs 5.
* § 20 Abs 1 (Amtsperiode), Abs 2a: Ende bei Trennung oder Auflösung nach § 103 als Zeitpunkt.
* § 21 Abs 5 (Gelöbnis später Eintretender in der ersten besuchten Sitzung; steht in `mandatsbeginn` als Lesart zu § 30 Abs 1).
* Die Verhinderungsgründe nach § 33 Abs 1 über die Befangenheit hinaus (Wertung), die Reihenfolge der Ersatzmitglieder nach der
  Wahlordnung.
-/

-- Modultabelle: §§ 19 bis 21, 30, 31, 33 K-AGO (Gemeinderat: Wahlabschnitt, erste Sitzung, Gelöbnis, Mandat) | `nichtig_unterbleibt_nie`, `erster_punkt_angelobung`

namespace AustrianLawLean.KtnAGO.Mandate

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.GemeindeOrdnung.Beschluss
open AustrianLawLean.GemeindeOrdnung.Sitzungsfristen

def beginn19 : Datum := ⟨2020, 10, 8⟩
def beginn21 : Datum := ⟨2025, 9, 1⟩
def beginn30 : Datum := ⟨2023, 1, 1⟩
def beginn31 : Datum := ⟨2014, 1, 1⟩

/-! ## Wahlabschnitt und Auflösung (§§ 19, 20) -/

/-- Anlässe für gesonderte Gemeinderatswahlen (§ 19 Abs 3 Z 2 lit a bis d; die Auflösung getrennt nach § 20 Abs 2 und 3). -/
inductive Anlass where
  /-- Kein gültiger Wahlvorschlag (lit a). -/
  | keinWahlvorschlag
  /-- Auflösung durch Beschluss (§ 20 Abs 2) oder nach § 103. -/
  | aufloesung
  /-- Auflösung, weil die Wahl für nichtig erklärt oder das Wahlverfahren aufgehoben wurde (§ 20 Abs 3). -/
  | aufloesungNichtig
  /-- Grenzänderung nach § 8 mit mehr Gemeinderatsmitgliedern (lit c). -/
  | grenzaenderung
  /-- Trennung nach § 8a (lit d). -/
  | trennung
  deriving DecidableEq, Repr

/-- § 19 Abs 4: nur bei Auflösung (außer § 20 Abs 3) und bei Verordnungen nach §§ 8, 8a kann die Wahl unterbleiben. -/
def kannUnterbleiben : Anlass → Bool
  | .aufloesung | .grenzaenderung | .trennung => true
  | .keinWahlvorschlag | .aufloesungNichtig => false

/-- § 19 Abs 4: Hat die Ausschreibung einer gesonderten Wahl zu unterbleiben? `tag` ist der Tag der Auflösung bzw. des
Inkrafttretens, `endeWahlabschnitt` das Ende des Wahlabschnittes. -/
def wahlUnterbleibt (anlass : Anlass) (tag endeWahlabschnitt : Datum) : Option Bool :=
  if Datum.lt endeWahlabschnitt tag then none
  else seit beginn19 tag (kannUnterbleiben anlass && Datum.le endeWahlabschnitt (tag.plusMonate 6))

/-- § 19 Abs 4: Nach einer Nichtigerklärung wird immer gesondert gewählt, gleich wie nah das Ende des Wahlabschnittes ist. -/
theorem nichtig_unterbleibt_nie (tag ende : Datum) : wahlUnterbleibt .aufloesungNichtig tag ende ≠ some true := by
  unfold wahlUnterbleibt seit kannUnterbleiben
  split
  · simp
  · split <;> simp

/-- § 20 Abs 2 mit § 37 Abs 1 und 2: Selbstauflösung: beschlussfähig (in der zweiten Sitzung mit der Hälfte) und zwei Drittel der Anwesenden (Enthaltung gilt nach § 39 Abs 2
als Ablehnung). -/
def aufloesungBeschlossen (tag endeWahlabschnitt : Datum) (ja anwesend mitglieder : Nat) (vorsitzAnwesend zweiteSitzung : Bool) :
    Option Wertung :=
  seit beginn19 tag
    (if Datum.lt endeWahlabschnitt tag then .nein else
      Wertung.und (AustrianLawLean.KtnAGO.Vorstand.beschlussfaehig anwesend mitglieder vorsitzAnwesend zweiteSitzung)
        (pruefeZahl ja anwesend (mindestensZweiDrittel ja anwesend)))

/-- 14 von 21 Anwesenden bei 23 Mitgliedern reichen, 13 nicht. -/
example : aufloesungBeschlossen ⟨2026, 6, 1⟩ ⟨2027, 2, 28⟩ 14 21 23 true false = some .ja ∧
    aufloesungBeschlossen ⟨2026, 6, 1⟩ ⟨2027, 2, 28⟩ 13 21 23 true false = some .nein ∧
    aufloesungBeschlossen ⟨2026, 6, 1⟩ ⟨2027, 2, 28⟩ 12 12 23 true false = some .nein ∧
    aufloesungBeschlossen ⟨2026, 6, 1⟩ ⟨2027, 2, 28⟩ 12 12 23 true true = some .ja ∧
    aufloesungBeschlossen ⟨2027, 3, 1⟩ ⟨2027, 2, 28⟩ 14 21 23 true false = some .nein := by decide +kernel

/-! ## Erste Sitzung (§ 21) -/

/-- § 21 Abs 1 Satz 1 und 2: Stand der Einberufung. -/
structure Wahl where
  wahltag : Datum
  /-- Ein Einspruch gegen die Wahl wurde bei der Gemeindewahlbehörde eingebracht. -/
  einspruch : Bool
  /-- Die Wahl wurde für nichtig erklärt. -/
  nichtig : Bool

/-- § 21 Abs 1 Satz 1: Einberufung binnen vier Wochen nach der Wahl. Bei Nichtigerklärung ist von der Einberufung abzusehen; eine
Fristversäumnis ordnet der Text dafür nicht an, und mit Einspruch sagt er nichts über die Frist: beides `offen`. -/
def einberufungRechtzeitig (w : Wahl) (einberufen : Datum) : Option Wertung :=
  seit beginn21 w.wahltag
    (if w.nichtig || w.einspruch then .offen else binnenTagen w.wahltag einberufen 28)

/-- § 21 Abs 1 Satz 2: Die Einberufung hat so zu erfolgen, dass der Gemeinderat innerhalb von sechs Wochen nach der Wahl zur
ersten Sitzung zusammentreten kann; gerechnet wird der Tag der Sitzung. Ein späterer Sitzungstag allein zeigt nicht, dass zu spät
einberufen wurde (der Text sagt ‚kann‘): dann `offen`, ebenso bei Nichtigerklärung oder Einspruch. -/
def ersteSitzungRechtzeitig (w : Wahl) (sitzung : Datum) : Option Wertung :=
  seit beginn21 w.wahltag
    (if w.nichtig || w.einspruch then .offen else match binnenTagen w.wahltag sitzung 42 with
      | .nein => .offen
      | antwort => antwort)

/-- Nach Nichtigerklärung der Wahl ist auch eine frühe Einberufung weder rechtzeitig noch verspätet. -/
example : einberufungRechtzeitig ⟨⟨2027, 2, 28⟩, false, true⟩ ⟨2027, 3, 10⟩ = some .offen := by decide +kernel

/-- § 21 Abs 1 Satz 3: Nach einem Einspruch darf bis eine Woche nach Zustellung der Entscheidung der Landeswahlbehörde nicht
einberufen werden. Die Antwort sagt nur, ob die Sperre vorbei ist. -/
def sperreVorbei (zustellung einberufen : Datum) : Option Bool :=
  seit beginn21 zustellung (Datum.lt (zustellung.plusTage 7) einberufen)

example : sperreVorbei ⟨2027, 3, 1⟩ ⟨2027, 3, 8⟩ = some false ∧ sperreVorbei ⟨2027, 3, 1⟩ ⟨2027, 3, 9⟩ = some true := by
  decide +kernel

/-- Wahl am Sonntag, 28. Februar 2027: bis 28. März (Ostersonntag) rechtzeitig, am 29. (Ostermontag) und 30. März offen, am
31. März verspätet. -/
example : einberufungRechtzeitig ⟨⟨2027, 2, 28⟩, false, false⟩ ⟨2027, 3, 28⟩ = some .ja ∧
    einberufungRechtzeitig ⟨⟨2027, 2, 28⟩, false, false⟩ ⟨2027, 3, 30⟩ = some .offen ∧
    einberufungRechtzeitig ⟨⟨2027, 2, 28⟩, false, false⟩ ⟨2027, 3, 31⟩ = some .nein := by decide +kernel

/-- § 21 Abs 1a: die Punkte der ersten Sitzung. -/
inductive Punkt where
  | angelobungGemeinderat
  | unterfertiger
  | wahlBuergermeister
  | angelobungBuergermeister
  | angelobungErsatz
  | wahlVorstand
  | angelobungVorstand
  | ausschuesse
  | aufgabenaufteilung
  | entsendung
  deriving DecidableEq, Repr

/-- Die ausschließlich vorgeschriebenen Punkte in ihrer Reihenfolge. `bgmDurchGemeinderat`: Fall des § 23 Abs 1a. -/
def pflichtpunkte (bgmDurchGemeinderat : Bool) : List Punkt :=
  [.angelobungGemeinderat, .unterfertiger] ++ (if bgmDurchGemeinderat then [.wahlBuergermeister] else []) ++
    [.angelobungBuergermeister, .angelobungErsatz, .wahlVorstand, .angelobungVorstand, .ausschuesse]

/-- § 21 Abs 1a: Die Tagesordnung enthält die Pflichtpunkte in ihrer Reihenfolge und danach höchstens die Aufgabenaufteilung
und die Entsendungen, in dieser Reihenfolge. -/
def tagesordnungZulaessig (bgmDurchGemeinderat : Bool) (t : List Punkt) : Bool :=
  [[], [.aufgabenaufteilung], [.entsendung], [.aufgabenaufteilung, .entsendung]].any
    (fun rest => t == pflichtpunkte bgmDurchGemeinderat ++ rest)

/-- Ohne Wahl durch den Gemeinderat: die sieben Punkte mit beiden Zusätzen sind zulässig, vertauscht nicht. -/
example : tagesordnungZulaessig false (pflichtpunkte false ++ [.aufgabenaufteilung, .entsendung]) = true ∧
    tagesordnungZulaessig false (pflichtpunkte false ++ [.entsendung, .aufgabenaufteilung]) = false ∧
    tagesordnungZulaessig true (pflichtpunkte false) = false ∧
    tagesordnungZulaessig true (pflichtpunkte true) = true := by decide +kernel

/-- § 21 Abs 1a: Jede zulässige Tagesordnung beginnt mit der Angelobung der Mitglieder des Gemeinderates. -/
theorem erster_punkt_angelobung (b : Bool) (t : List Punkt) (h : tagesordnungZulaessig b t = true) :
    t.head? = some .angelobungGemeinderat := by
  unfold tagesordnungZulaessig at h
  obtain ⟨rest, _, he⟩ := List.any_eq_true.mp h
  rw [beq_iff_eq] at he
  subst he
  cases b <;> rfl

/-- § 21 Abs 2: Wer führt in der ersten Sitzung den Vorsitz? -/
inductive Vorsitz where
  | neuerBuergermeister
  | aeltestesMitglied
  deriving DecidableEq, Repr

/-- § 21 Abs 2: der neugewählte Bürgermeister, außer er ist verhindert oder der Gemeinderat wählt den Bürgermeister. -/
def vorsitzErsteSitzung (bgmVerhindert bgmDurchGemeinderat : Bool) : Vorsitz :=
  if bgmVerhindert || bgmDurchGemeinderat then .aeltestesMitglied else .neuerBuergermeister

example : vorsitzErsteSitzung false false = .neuerBuergermeister ∧ vorsitzErsteSitzung false true = .aeltestesMitglied ∧
    vorsitzErsteSitzung true false = .aeltestesMitglied := by decide

/-! ## Gelöbnis und Gemeinderatspartei (§ 21 Abs 3 bis 7) -/

structure Geloebnis where
  /-- Die Worte „Ich gelobe“ wurden gesprochen. -/
  worte : Bool
  /-- Beschränkung oder Vorbehalt. -/
  vorbehalt : Bool
  /-- Religiöse Beteuerung. -/
  religioes : Bool

/-- § 21 Abs 3 und 6: Ist das Gelöbnis abgelegt? `false` heißt nur „nicht abgelegt“; als verweigert gilt es nach Abs 6 bei
Beschränkung oder Vorbehalt. -/
def geloebnisAbgelegt (g : Geloebnis) : Bool := g.worte && !g.vorbehalt

/-- Ausgewiesen (folgt aus der Definition). § 21 Abs 6 Satz 2: Die religiöse Beteuerung ändert nichts. -/
theorem religioes_unerheblich (w v r s : Bool) : geloebnisAbgelegt ⟨w, v, r⟩ = geloebnisAbgelegt ⟨w, v, s⟩ := rfl

/-- § 21 Abs 6a: Vor dem Gelöbnis nur die Vorsitzführung nach Abs 2. -/
def handlungErlaubt (gelobt vorsitzNachAbs2 : Bool) : Bool := gelobt || vorsitzNachAbs2

example : handlungErlaubt false false = false ∧ handlungErlaubt false true = true := by decide

/-- § 21 Abs 4: mindestens so viele angelobte Ersatzmitglieder je Gemeinderatspartei wie ihre Mitglieder. -/
def ersatzAngelobungReicht (angelobt mitgliederDerPartei : Nat) : Bool := decide (mitgliederDerPartei ≤ angelobt)

example : ersatzAngelobungReicht 3 3 = true ∧ ersatzAngelobungReicht 2 3 = false := by decide

/-- § 21 Abs 7: Person auf einem Wahlvorschlag; die spätere Erklärung ist eine eigene Eingabe. -/
structure Kandidatur where
  wahlvorschlag : Nat
  spaetereErklaerung : Option Nat

/-- § 21 Abs 7: die Gemeinderatspartei leitet sich vom Wahlvorschlag ab. -/
def gemeinderatspartei (k : Kandidatur) : Nat := k.wahlvorschlag

/-- Ausgewiesen (folgt aus der Definition). § 21 Abs 7: Spätere Erklärungen ändern die Zugehörigkeit nicht. -/
theorem parteiaustritt_unerheblich (w : Nat) (a b : Option Nat) : gemeinderatspartei ⟨w, a⟩ = gemeinderatspartei ⟨w, b⟩ := rfl

/-! ## Beginn und Ende des Mandates (§ 30) -/

/-- § 30 Abs 1: Das Mandat beginnt mit dem Zusammentritt, bei später Eintretenden mit der ersten besuchten Sitzung. -/
def mandatsbeginn (zusammentritt : Datum) (spaeterEingetreten : Option Datum) : Option Datum :=
  seit beginn30 zusammentritt (spaeterEingetreten.getD zusammentritt)

example : mandatsbeginn ⟨2027, 4, 1⟩ none = some ⟨2027, 4, 1⟩ ∧ mandatsbeginn ⟨2027, 4, 1⟩ (some ⟨2027, 6, 3⟩) = some ⟨2027, 6, 3⟩ := by
  decide +kernel

/-- § 30 Abs 3: Verzichtserklärung. -/
structure Verzicht where
  schriftlich : Bool
  eigenhaendig : Bool
  einlangen : Datum
  /-- In der Erklärung genannter Zeitpunkt. -/
  genannt : Option Datum
  /-- Beigefügte Bedingung. -/
  bedingung : Bool

/-- § 30 Abs 3 Satz 2: wirksam ab dem Einlangen oder dem späteren genannten Zeitpunkt. -/
def wirksamTag (v : Verzicht) : Datum :=
  match v.genannt with
  | some d => if Datum.lt v.einlangen d then d else v.einlangen
  | none => v.einlangen

/-- § 30 Abs 3: Tag, ab dem das Mandat durch Verzicht endet; `some none`, wenn die Form fehlt. -/
def verzichtWirksamAb (v : Verzicht) : Option (Option Datum) :=
  seit beginn30 v.einlangen (if v.schriftlich && v.eigenhaendig then some (wirksamTag v) else none)

/-- Ausgewiesen (folgt aus der Definition). § 30 Abs 3 Satz 3: Bedingungen haben keine Wirkung. -/
theorem bedingung_unwirksam (s e : Bool) (d : Datum) (g : Option Datum) (a b : Bool) :
    verzichtWirksamAb ⟨s, e, d, g, a⟩ = verzichtWirksamAb ⟨s, e, d, g, b⟩ := rfl

/-- Ein späterer Zeitpunkt wirkt, ein früherer nicht; ohne Unterschrift kein Verzicht. -/
example : verzichtWirksamAb ⟨true, true, ⟨2027, 5, 3⟩, some ⟨2027, 6, 30⟩, false⟩ = some (some ⟨2027, 6, 30⟩) ∧
    verzichtWirksamAb ⟨true, true, ⟨2027, 5, 3⟩, some ⟨2027, 4, 1⟩, true⟩ = some (some ⟨2027, 5, 3⟩) ∧
    verzichtWirksamAb ⟨true, false, ⟨2027, 5, 3⟩, none, false⟩ = some none := by decide +kernel

/-- § 30 Abs 3 Satz 4: Widerruf nach dem Einlangen ist ausgeschlossen. Am selben Tag (Reihenfolge unbekannt) und davor sagt der
Satz nichts. -/
def widerrufAusgeschlossen (einlangen widerruf : Datum) : Option Wertung :=
  seit beginn30 einlangen (if Datum.lt einlangen widerruf then .ja else .offen)

example : widerrufAusgeschlossen ⟨2027, 5, 3⟩ ⟨2027, 5, 4⟩ = some .ja ∧
    widerrufAusgeschlossen ⟨2027, 5, 3⟩ ⟨2027, 5, 3⟩ = some .offen := by decide +kernel

/-! ## Mandatsverlust (§ 31) -/

/-- § 31 Abs 1 lit c: Zeitraum vom ersten bis zum letzten Tag mindestens zwei Monate? Ein Tag weniger ist `offen`. -/
def zweiMonate (von bis_ : Datum) : Wertung :=
  if von.jahr < 2000 ∨ Datum.lt bis_ von then .offen
  else if Datum.le (von.plusMonate 2) bis_ then .ja
  else if (von.plusMonate 2).toTag = bis_.toTag + 1 then .offen
  else .nein

example : zweiMonate ⟨2027, 1, 15⟩ ⟨2027, 3, 15⟩ = .ja ∧ zweiMonate ⟨2027, 1, 15⟩ ⟨2027, 3, 14⟩ = .offen ∧
    zweiMonate ⟨2027, 1, 15⟩ ⟨2027, 3, 13⟩ = .nein := by decide +kernel

/-- § 31 Abs 1: die Tatsachen der Gründe. -/
structure Mitglied where
  geloebnisVerweigert : Bool
  waehlbarkeitVerloren : Bool
  /-- Nachträglich bekannt gewordener Grund, der die Wählbarkeit gehindert hätte. -/
  hinderungsgrundBekannt : Bool
  /-- Eintritt verzögert vom ersten bis zum letzten Tag, und ob schuldhaft. -/
  eintrittVerzoegert : Option (Datum × Datum)
  schuldhaft : Wertung
  /-- Zeitraum des Fernbleibens, vom ersten bis zum letzten versäumten Sitzungstag. -/
  ferngeblieben : Option (Datum × Datum)
  /-- Innerhalb dieses Zeitraumes wurde an einer Sitzung teilgenommen; dann ist er nicht „ununterbrochen“. -/
  dazwischenTeilgenommen : Bool
  /-- Die nächste nach dem letzten versäumten Tag wieder besuchte Sitzung; `none`: keine bekannt. -/
  naechsteTeilnahme : Option Datum
  triftigerGrund : Wertung
  /-- Schriftliche Aufforderung des Bürgermeisters nach § 27 Abs 3 mit Hinweis auf die Rechtsfolgen. -/
  aufgefordert : Bool

/-- § 31 Abs 1 lit c erster Fall. -/
def verzoegert (m : Mitglied) : Wertung :=
  match m.eintrittVerzoegert with
  | some (a, b) => Wertung.und (zweiMonate a b) m.schuldhaft
  | none => .nein

/-- § 31 Abs 1 lit c: Zeitraum ohne Teilnahme. Liegen die versäumten Tage weniger als zwei Monate auseinander, steht `nein` nur
fest, wenn vor Ablauf der zwei Monate wieder teilgenommen wurde. -/
def zeitraumOhneTeilnahme (von bis_ : Datum) (naechste : Option Datum) : Wertung :=
  match zweiMonate von bis_ with
  | .nein => match naechste with
    | some t => if Datum.lt bis_ t && Datum.lt t (von.plusMonate 2) then .nein else .offen
    | none => .offen
  | antwort => antwort

/-- Versäumt am 15. Jänner und 1. März 2027: mit Teilnahme am 10. März nein, erst am 3. Mai offen. -/
example : zeitraumOhneTeilnahme ⟨2027, 1, 15⟩ ⟨2027, 3, 1⟩ (some ⟨2027, 3, 10⟩) = .nein ∧
    zeitraumOhneTeilnahme ⟨2027, 1, 15⟩ ⟨2027, 3, 1⟩ (some ⟨2027, 5, 3⟩) = .offen ∧
    zeitraumOhneTeilnahme ⟨2027, 1, 15⟩ ⟨2027, 3, 1⟩ none = .offen := by decide +kernel

/-- § 31 Abs 1 lit c zweiter Fall, für den eingegebenen Zeitraum: Er muss ununterbrochen sein. -/
def abwesend (m : Mitglied) : Wertung :=
  match m.ferngeblieben with
  | some (a, b) =>
      if m.dazwischenTeilgenommen then .nein
      else Wertung.und (Wertung.und (zeitraumOhneTeilnahme a b m.naechsteTeilnahme) (Wertung.nicht m.triftigerGrund))
        (if m.aufgefordert then .ja else .offen)
  | none => .nein

/-- § 31 Abs 1: Ist ein Grund für den Mandatsverlust gegeben? Das ist noch kein Verlust (Abs 2). -/
def verlustGrund (stichtag : Datum) (m : Mitglied) : Option Wertung :=
  seit beginn31 stichtag
    (Wertung.oder (Wertung.ofBool (m.geloebnisVerweigert || m.waehlbarkeitVerloren || m.hinderungsgrundBekannt))
      (Wertung.oder (verzoegert m) (abwesend m)))

/-- Beispieldaten: ein Mitglied, das zwei Monate ohne triftigen Grund fehlte. -/
def musterFern : Mitglied :=
  ⟨false, false, false, none, .offen, some (⟨2027, 1, 10⟩, ⟨2027, 3, 10⟩), false, none, .nein, true⟩

example : verlustGrund ⟨2027, 3, 11⟩ musterFern = some .ja ∧
    verlustGrund ⟨2027, 3, 11⟩ { musterFern with triftigerGrund := .ja } = some .nein ∧
    verlustGrund ⟨2027, 3, 11⟩ { musterFern with ferngeblieben := none, geloebnisVerweigert := true } = some .ja ∧
    verlustGrund ⟨2027, 3, 11⟩ { musterFern with aufgefordert := false } = some .offen ∧
    verlustGrund ⟨2027, 3, 11⟩ { musterFern with dazwischenTeilgenommen := true } = some .nein ∧
    verlustGrund ⟨2013, 12, 31⟩ musterFern = none := by decide +kernel

/-- § 30 Abs 2: die Gründe, aus denen das Mandat endet. Der Mandatsverlust zählt erst mit der Erklärung (§ 31 Abs 1 und 2),
nicht schon mit dem Grund aus `verlustGrund`. -/
def mandatEndet (tod verzichtWirksam wahlNichtig verlustErklaert neuerGemeinderatZusammengetreten : Bool) : Bool :=
  tod || verzichtWirksam || wahlNichtig || verlustErklaert || neuerGemeinderatZusammengetreten

/-- Auch wer seit zwei Monaten ohne triftigen Grund fehlt, behält das Mandat, solange der Verlust nicht erklärt ist. -/
example : verlustGrund ⟨2027, 3, 11⟩ musterFern = some .ja ∧ mandatEndet false false false false false = false ∧
    mandatEndet false false false true false = true := by decide +kernel

/-! ## Ersatzmitglieder (§ 33) -/

/-- § 33 Abs 1: Bei Verhinderung tritt das Ersatzmitglied ein; Befangenheit ist jedenfalls ein Verhinderungsgrund. -/
def ersatzTritt (befangen sonstVerhindert : Bool) : Bool := befangen || sonstVerhindert

/-- § 33 Abs 2: Ein Ersatzmitglied ist weder in den Gemeindevorstand noch in einen Ausschuss wählbar. -/
def waehlbarInVorstandOderAusschuss (ersatzmitglied : Bool) : Bool := !ersatzmitglied

example : ersatzTritt true false = true ∧ ersatzTritt false false = false ∧ waehlbarInVorstandOderAusschuss true = false ∧
    waehlbarInVorstandOderAusschuss false = true := by decide

end AustrianLawLean.KtnAGO.Mandate
