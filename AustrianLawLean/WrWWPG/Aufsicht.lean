import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.WrWWPG.Anzeige

/-!
# Wiener Wohn- und Pflegeheimgesetz (WWPG): Aufsicht, Untersagung, Unterlagen, innovative Modelle, Heimkommission (§§ 22 Abs 2 und 5, 24, 28, 29, 32 Abs 9 WWPG)

Fassung: RIS, Landesrecht Wien, Gesamte Rechtsvorschrift für Wiener Wohn- und Pflegeheimgesetz (CC BY 4.0),
Gesetzesnummer `20000277`, StF LGBl Nr 15/2005. Dokumentnummern: § 22 `LWI40005175`, § 24 `LWI40005177`, § 28 `LWI40005181`, § 29 `LWI40005182`,
§ 32 `LWI40005185`.

Zitate (wörtlich nach dem RIS-Text):
* **§ 28 Abs 2 WWPG:** „Der Magistrat hat den Betrieb eines Heimes im Fall einer Beschwerde unverzüglich und darüber hinaus längstens in Abständen von einem Jahr von Amts wegen zu überprüfen.“
* **§ 28 Abs 4 WWPG:** „Werden bei der Überprüfung eines Heimes Mängel festgestellt, hat der Magistrat dem Heimträger die Behebung der Mängel unter Setzung einer angemessenen Frist aufzutragen.“
* **§ 28 Abs 6 WWPG:** „Der Magistrat hat den Betrieb eines Heimes ganz oder teilweise zu untersagen, wenn:“ „schwerwiegende Mängel vorliegen, die nicht behebbar sind oder zu deren Behebung der Heimträger nicht bereit ist;“ „schwerwiegende Mängel trotz Erteilung eines Auftrages nach Abs. 4 nicht behoben wurden;“
* **§ 28 Abs 7 WWPG:** „Ein nach Abs. 6 erlassener Bescheid ist wieder aufzuheben, wenn auf Grund einer neuerlichen Überprüfung oder durch Vorlage von Unterlagen, aus denen die Mängelbehebung hervorgeht, feststeht, dass der Grund für die Untersagung weggefallen ist.“
* **§ 22 Abs 5 WWPG:** „kann der Magistrat die angezeigte Maßnahme nach fruchtlosem Ablauf einer vom Magistrat gesetzten angemessenen Frist untersagen.“
* **§ 24 Abs 3 WWPG:** „ist die Bewilligung zurückzunehmen.“
* **§ 32 Abs 9 WWPG:** „kann der Magistrat den Weiterbetrieb des Heimes jederzeit auch ohne Vorliegen der Voraussetzungen nach Abs. 3 und 6 untersagen.“
* **§ 29 Abs 4 WWPG:** „Die Heimkommission ist von der Vorsitzenden oder vom Vorsitzenden regelmäßig, mindestens zweimal pro Jahr, einzuberufen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Annahmen (Lesarten):
(1) Die Jahresfrist der Überprüfung (§ 28 Abs 2) rechnet das Modell vom Tag der letzten Überprüfung mit `Datum.plusJahre`. Ob
    sich ihr Ende an einem freien Tag verschiebt, sagt das Gesetz nicht: Am Jahrestag selbst ist sie noch gewahrt, danach nicht.
    Ob auch eine Prüfung nach Beschwerde die Jahresfrist neu beginnen lässt, sagt der Text nicht; das Modell nimmt jede
    Überprüfung. Fällt der Jahrestag auf einen freien Tag, ist der nächste Werktag offen (`ueberpruefungUeberfaellig`).
(2) ‚Kann … untersagen‘ (§ 22 Abs 5) und ‚können … zugelassen werden‘ (§ 24 Abs 1) sind Ermessen: Liegen die Voraussetzungen vor,
    ist das Ergebnis `offen`; fehlt eine, `nein`. Die Pflichten des § 28 Abs 6 und des § 24 Abs 3 sind „hat“ und „ist“.
(3) § 22 Abs 5 nennt Aufnahme, Erweiterung und „sonstige wesentliche Änderung“, nicht die wesentliche Einschränkung, nicht die
    Einstellung. Für diese gibt das Modell hier `nein` (keine Untersagung nach Abs 5).
(4) ‚Mindestens der Hälfte der Mitglieder‘ (§ 29 Abs 4): 2 · Verlangende ≥ Mitglieder. Ersatzmitglieder zählt das Gesetz eigens.

## Geltungsbeginn

Die RIS-Dokumente dieser Bestimmungen führen als Inkrafttreten den 1. Jänner 2014. Seither wurde das Gesetz durch LGBl Nr
30/2015 (nur § 21), 49/2018 (§§ 17, 25 und 26, sprachlich und im Datenschutzverweis) und 30/2020 (§ 2) geändert. Die Funktionen
mit `stichtag` geben für frühere Tage `none`; die Fassungen vor 2014 sind nicht gelesen.

## Rechtsprechung

Abfrage im RIS am 28. Dezember 2026: Rechtssätze von VwGH und VfGH zu ‚WWPG‘ keine Treffer (aus früherer Abfrage
der Entscheidungstexte: VwGH Ra 2015/10/0118 zu §§ 4 und 31, siehe `WrWWPG.Strafen`); VwGH-Rechtssätze zu ‚Wiener Wohn- und Pflegeheimgesetz‘ ein
Treffer (2011/04/0184, betrifft das Steiermärkische Pflegeheimgesetz); LVwG Wien zu ‚WWPG‘ zwei Treffer (VGW-111/077/13686/2024,
Baurecht; VGW-123/074/10317/2022, Vergaberecht). Keine der gelesenen Entscheidungen legt die hier gerechneten Bestimmungen aus.
Nicht abgefragt: die Suche nach dem Gesetzestitel bei LVwG und VfGH.

## Befunde

* **Untersagen ist Pflicht (`untersagen_bei_nicht_behebbar`):** Nicht behebbare schwerwiegende Mängel führen zur Untersagung.
* **Einschränkung ohne Unterlagen (`einschraenkung_nicht_nach_abs5`):** Fehlen bei der wesentlichen Einschränkung Unterlagen, gibt
  Abs 5 keine Untersagung.

## Nicht modelliert

Der Mängelauftrag selbst mit seiner Frist (§ 28 Abs 4), die Überprüfungsbefugnisse (§ 28 Abs 3), § 24 Abs 6, die
Zulassung unter Aufträgen (§ 22 Abs 8, Ermessen), die Zustellungen an den Sozialhilfeträger (§ 22 Abs 10, § 23 Abs 4,
§ 24 Abs 5, § 28 Abs 9 und 10), die Beschwerden an das Verwaltungsgericht Wien, die Unterlagen bei Erweiterung und Änderung (§ 22 Abs 3), die
Auflagen nach § 28 Abs 5 und die
Geschäftsordnung (§ 29 Abs 5 und 6). Von § 32 ist nur Abs 9 gerechnet: Die Fristen der Abs 1 bis 7 für die beim
Inkrafttreten bestehenden Heime sind abgelaufen (zuletzt Abs 7 am 31. Dezember 2019) und hängen am nicht gelesenen Tag der
Kundmachung. § 33 regelt das Inkrafttreten.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 22 Abs 2 und 5, §§ 24, 28, 29 WWPG (Landesrecht Wien): Aufsicht, Untersagung, Unterlagen, Heimkommission | `untersagen_bei_nicht_behebbar`, `einschraenkung_nicht_nach_abs5`

namespace AustrianLawLean.WrWWPG.Aufsicht

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht ofBool)
open AustrianLawLean.Grundlagen.Fristende (Ende Regel argKalender)
open AustrianLawLean.WrWWPG.Anzeige (Massnahme)

/-- Der erste Tag, für den das Modell antwortet (siehe „Geltungsbeginn“). -/
def giltAb : AustrianLawLean.Grundlagen.Datum := ⟨2014, 1, 1⟩

/-! ## Überprüfung (§ 28 Abs 2) -/

/-- Das Ende der Jahresfrist nach der letzten Überprüfung (Annahme 1). -/
def naechsteUeberpruefung (letzte : Datum) : Ende :=
  let tag := (letzte.plusJahre 1).toTag
  Ende.aus (Regel.ende .keine (argKalender .offen) tag).frueh (Regel.ende .avg33 (argKalender .offen) tag).spaet

/-- § 28 Abs 2: Ist am `heute` ohne neue Überprüfung die Jahresfrist überschritten? Bis zum Jahrestag nein, nach dem spätest
    möglichen Ende ja, dazwischen offen. Vor `giltAb` gerechnet: offen. -/
def ueberpruefungUeberfaellig (letzte heute : Datum) : Wertung :=
  if Datum.lt letzte giltAb then .offen
  else
    let e := naechsteUeberpruefung letzte
    if heute.toTag ≤ e.frueh then .nein else if e.spaet < heute.toTag then .ja else .offen

/-- **Jahrestag:** Nach einer Überprüfung am 2. März 2026 (Montag) ist der 2. März 2027 noch in der Frist, der 3. März nicht mehr.
    Nach einer Überprüfung am 6. März 2026 endet die Frist am Samstag 6. März 2027: Am 8. März ist es offen. -/
theorem ueberpruefung_jahrestag :
    ueberpruefungUeberfaellig ⟨2026, 3, 2⟩ ⟨2027, 3, 2⟩ = .nein ∧ ueberpruefungUeberfaellig ⟨2026, 3, 2⟩ ⟨2027, 3, 3⟩ = .ja ∧
      ueberpruefungUeberfaellig ⟨2026, 3, 6⟩ ⟨2027, 3, 8⟩ = .offen ∧
      ueberpruefungUeberfaellig ⟨2026, 3, 6⟩ ⟨2027, 3, 9⟩ = .ja := by decide +kernel

/-! ## Mängelauftrag und Untersagung (§ 28 Abs 4, 6, 7) -/

/-- Was bei der Überprüfung festgestellt ist. -/
structure Befundlage where
  /-- Mängel wurden festgestellt. -/
  maengel : Bool
  /-- Die Mängel sind schwerwiegend. -/
  schwerwiegend : Wertung := .offen
  /-- Die Mängel sind behebbar. -/
  behebbar : Wertung := .offen
  /-- Der Heimträger ist zur Behebung bereit. -/
  bereit : Wertung := .offen
  /-- Ein Auftrag nach Abs 4 wurde erteilt, die Frist ist abgelaufen und die Mängel sind nicht behoben. -/
  trotzAuftragNichtBehoben : Bool
  /-- Z 3: unmittelbar drohende Gefahr für Leben oder Gesundheit, die einen Auftrag oder Auflagen nicht abwarten lässt. -/
  unmittelbareGefahr : Wertung := .offen
  deriving DecidableEq

/-- Ein Beispiel: kleine behebbare Mängel. -/
def musterLeichteMaengel : Befundlage :=
  { maengel := true, schwerwiegend := .nein, behebbar := .ja, bereit := .ja, trotzAuftragNichtBehoben := false,
    unmittelbareGefahr := .nein }

/-- § 28 Abs 6: Hat der Magistrat den Betrieb ganz oder teilweise zu untersagen? Z 1: schwerwiegende Mängel, die nicht behebbar sind
    oder zu deren Behebung der Heimträger nicht bereit ist. Z 2: schwerwiegende Mängel trotz Auftrags nicht behoben. Z 3:
    unmittelbar drohende Gefahr. -/
def zuUntersagen (b : Befundlage) : Wertung :=
  oder (und (ofBool b.maengel) (und b.schwerwiegend (oder (nicht b.behebbar) (oder (nicht b.bereit) (ofBool b.trotzAuftragNichtBehoben)))))
    b.unmittelbareGefahr

/-- **Schwerwiegend und nicht behebbar: untersagen.** -/
theorem untersagen_bei_nicht_behebbar (b : Befundlage) (hm : b.maengel = true) (hs : b.schwerwiegend = .ja)
    (hb : b.behebbar = .nein) : zuUntersagen b = .ja := by
  obtain ⟨m, s, bh, br, t, g⟩ := b
  cases br <;> cases t <;> cases g <;> simp_all [zuUntersagen, Wertung.und, Wertung.oder, Wertung.nicht, ofBool]

/-- **Leichte Mängel allein** und ohne unmittelbare Gefahr führen nicht zur Untersagung. -/
theorem leichte_maengel_kein_verbot (b : Befundlage) (hs : b.schwerwiegend = .nein) (hg : b.unmittelbareGefahr = .nein) :
    zuUntersagen b = .nein := by
  obtain ⟨m, s, bh, br, t, g⟩ := b
  subst hs hg
  cases m <;> cases bh <;> cases br <;> cases t <;> decide

example : zuUntersagen musterLeichteMaengel = .nein := by decide

example : zuUntersagen { musterLeichteMaengel with schwerwiegend := .ja } = .nein ∧
    zuUntersagen { musterLeichteMaengel with schwerwiegend := .ja, trotzAuftragNichtBehoben := true } = .ja ∧
    zuUntersagen { musterLeichteMaengel with schwerwiegend := .ja, bereit := .nein } = .ja ∧
    zuUntersagen { musterLeichteMaengel with unmittelbareGefahr := .ja } = .ja ∧
    zuUntersagen { musterLeichteMaengel with schwerwiegend := .offen, behebbar := .nein } = .offen := by decide

/-- § 28 Abs 7: Ein Untersagungsbescheid ist aufzuheben, wenn auf Grund neuerlicher Überprüfung oder vorgelegter Unterlagen
    feststeht, dass der Grund weggefallen ist. `behebungsunterlagenVorgelegt`: vorgelegte Unterlagen, aus denen die
    Mängelbehebung hervorgeht. -/
def aufzuheben (neuUeberprueft behebungsunterlagenVorgelegt grundWeggefallen : Bool) : Bool :=
  (neuUeberprueft || behebungsunterlagenVorgelegt) && grundWeggefallen

example : aufzuheben true false true = true ∧ aufzuheben false true true = true ∧ aufzuheben false false true = false ∧
    aufzuheben true true false = false := by decide

/-! ## Unterlagen der Anzeige (§ 22 Abs 2 und 5) -/

/-- § 22 Abs 2: die Ziffern der Unterlagen bei der Aufnahme. Z 2 (Verlässlichkeit) nur für natürliche Personen: den Heimträger, wenn
    er eine ist, und die für ihn handelnden natürlichen Personen (auch bei einer juristischen Person). -/
def unterlagenAufnahme (traegerNatuerlich handelndeNatuerlich : Bool) : List Nat :=
  if traegerNatuerlich || handelndeNatuerlich then [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12]
  else [1, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12]

/-- Die fehlenden Ziffern bei der Aufnahme. -/
def fehlendeUnterlagen (traegerNatuerlich handelndeNatuerlich : Bool) (vorgelegt : List Nat) : List Nat :=
  (unterlagenAufnahme traegerNatuerlich handelndeNatuerlich).filter (fun z => !vorgelegt.contains z)

/-- **Verlässlichkeitsnachweis auch bei der Gesellschaft mit handelnder Person.** -/
theorem verlaesslichkeit_nur_natuerliche :
    fehlendeUnterlagen false false [1, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12] = [] ∧
      fehlendeUnterlagen false true [1, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12] = [2] ∧
      fehlendeUnterlagen true false [1, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12] = [2] := by decide

/-- § 22 Abs 5: Kann der Magistrat die angezeigte Maßnahme wegen fehlender Unterlagen untersagen? Nur Aufnahme, Erweiterung und
    sonstige wesentliche Änderung (Annahme 3), nach fruchtlosem Ablauf einer angemessenen Frist; dann Ermessen (`offen`). -/
def untersagungWegenUnterlagen (m : Massnahme) (unterlagenFehlen fristFruchtlos : Bool) : Wertung :=
  match m with
  | .aufnahme | .erweiterung | .sonstigeAenderung => if unterlagenFehlen && fristFruchtlos then .offen else .nein
  | .wesentlicheEinschraenkung | .einstellung | .traegerwechsel => .nein

/-- **Die wesentliche Einschränkung** ist in Abs 5 nicht genannt (ausgewiesen: entfaltet nur die Definition). -/
theorem einschraenkung_nicht_nach_abs5 (u f : Bool) :
    untersagungWegenUnterlagen .wesentlicheEinschraenkung u f = .nein := rfl

example : untersagungWegenUnterlagen .aufnahme true true = .offen ∧ untersagungWegenUnterlagen .aufnahme true false = .nein ∧
    untersagungWegenUnterlagen .erweiterung false true = .nein ∧ untersagungWegenUnterlagen .sonstigeAenderung true true = .offen ∧
    untersagungWegenUnterlagen .einstellung true true = .nein := by decide

/-! ## Innovative Modelle (§ 24) -/

/-- § 24 Abs 1: Kann ein abweichendes Modell zugelassen werden? Vorausgesetzt ist ein Antrag („auf Antrag“). Nur wenn glaubhaft gemacht ist, dass die Ziele gleichermaßen
    erreicht werden; dann Ermessen (`offen`, Annahme 2). -/
def modellZulassbar (antrag : Bool) (glaubhaft : Wertung) : Wertung := und (ofBool antrag) (und glaubhaft .offen)

/-- § 24 Abs 3: Die Bewilligung ist zurückzunehmen, wenn die Ziele trotz Auflagen nicht erreicht werden und auch mit weiteren Auflagen
    nicht zu erwarten ist, dass sie erreicht werden. -/
def bewilligungZurueckzunehmen (zieleVerfehlt weitereAuflagenHelfenNicht : Wertung) : Wertung :=
  und zieleVerfehlt weitereAuflagenHelfenNicht

/-- § 24 Abs 2: Weitere Auflagen sind vorzuschreiben, wenn sie notwendig und geeignet sind. -/
def auflagenVorzuschreiben (notwendig geeignet : Wertung) : Wertung := und notwendig geeignet

example : modellZulassbar true .nein = .nein ∧ modellZulassbar true .ja = .offen ∧ modellZulassbar false .ja = .nein ∧ bewilligungZurueckzunehmen .ja .ja = .ja ∧
    bewilligungZurueckzunehmen .ja .nein = .nein ∧ auflagenVorzuschreiben .ja .nein = .nein ∧
    auflagenVorzuschreiben .ja .ja = .ja := by decide

/-! ## Heimkommission (§ 29) -/

/-- Die Zusammensetzung (§ 29 Abs 2): Zahl der Mitglieder je Gruppe und der Ersatzmitglieder. -/
structure Kommission where
  /-- Z 1: Fachleute aus dem Pflegebereich. -/
  pflege : Nat
  /-- Z 2: Vertreter der Heimträger. -/
  traeger : Nat
  /-- Z 3: Ärzte. -/
  arzt : Nat
  /-- Z 4: auf Beschwerdemanagement in der Pflege spezialisierte Personen. -/
  beschwerde : Nat
  /-- Zahl der Ersatzmitglieder. -/
  ersatz : Nat

/-- Die Mindestbesetzung (§ 29 Abs 2: „jedenfalls“). -/
def besetzt (k : Kommission) : Bool :=
  decide (2 ≤ k.pflege) && decide (2 ≤ k.traeger) && decide (1 ≤ k.arzt) && decide (1 ≤ k.beschwerde) &&
    decide (k.pflege + k.traeger + k.arzt + k.beschwerde ≤ k.ersatz)

/-- § 29 Abs 4: Die Vorsitzende hat einzuberufen, wenn mindestens die Hälfte der Mitglieder es verlangt. -/
def aufVerlangenEinzuberufen (verlangende mitglieder : Nat) : Bool := decide (mitglieder ≤ 2 * verlangende)

/-- § 29 Abs 4: „mindestens zweimal pro Jahr“. Ob auch „regelmäßig“ einberufen wurde, prüft die Funktion nicht. -/
def mindestensZweiSitzungen (imJahr : Nat) : Bool := decide (2 ≤ imJahr)

/-- **Die Hälfte genügt:** Von sechs Mitgliedern genügen drei, zwei nicht; von sieben erst vier. -/
theorem verlangen_haelfte :
    aufVerlangenEinzuberufen 3 6 = true ∧ aufVerlangenEinzuberufen 2 6 = false ∧ aufVerlangenEinzuberufen 3 7 = false ∧
      aufVerlangenEinzuberufen 4 7 = true := by decide

example : besetzt ⟨2, 2, 1, 1, 6⟩ = true ∧ besetzt ⟨1, 2, 1, 1, 6⟩ = false ∧ besetzt ⟨2, 1, 1, 1, 6⟩ = false ∧
    besetzt ⟨2, 2, 0, 1, 6⟩ = false ∧ besetzt ⟨2, 2, 1, 0, 6⟩ = false ∧ besetzt ⟨2, 2, 1, 1, 5⟩ = false ∧
    mindestensZweiSitzungen 2 = true ∧ mindestensZweiSitzungen 1 = false := by decide

/-! ## Mit Stichtag, bestehende Heime -/

/-- § 28 Abs 6 am `stichtag`; `none` vor `giltAb`. -/
def zuUntersagenAm (stichtag : Datum) (b : Befundlage) : Option Wertung :=
  if Datum.lt stichtag giltAb then none else some (zuUntersagen b)

/-- § 32 Abs 9: Hat der Träger eines beim Inkrafttreten bestehenden Heimes den Weiterbetrieb nicht fristgerecht angezeigt
    (Abs 2 und 5), kann der Magistrat ihn jederzeit auch ohne die Voraussetzungen der Abs 3 und 6 untersagen: Ermessen
    (`offen`). Sonst gibt Abs 9 keine Befugnis (`nein`; andere Gründe, etwa § 28 Abs 6, bleiben). -/
def untersagungBestandsheim (bestand anzeigeFristgerecht : Bool) : Wertung :=
  if bestand && !anzeigeFristgerecht then .offen else .nein

/-- **Nur das Bestandsheim ohne Anzeige.** -/
theorem abs9_nur_bestandsheim_ohne_anzeige (b a : Bool) :
    untersagungBestandsheim b a = .offen ↔ b = true ∧ a = false := by
  cases b <;> cases a <;> simp [untersagungBestandsheim]

example : zuUntersagenAm ⟨2013, 12, 31⟩ musterLeichteMaengel = none ∧
    zuUntersagenAm ⟨2014, 1, 1⟩ musterLeichteMaengel = some .nein ∧ untersagungBestandsheim false false = .nein ∧
    ueberpruefungUeberfaellig ⟨2013, 3, 1⟩ ⟨2020, 1, 1⟩ = .offen := by decide +kernel

end AustrianLawLean.WrWWPG.Aufsicht
