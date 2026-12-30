import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.Fristende

/-!
# Kärnten: Spielerschutz im Automatensalon (§ 14 K-SGAG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Kärnten, Gesetzesnummer 20000248, § 14 (`LKT40019969`), in Kraft seit 10. Dezember 2024
(LGBl. Nr. 88/2024), geltende Fassung am 29. Dezember 2026.

Zitate (wörtlich, gekürzt mit …):
* **§ 14 Abs 2** (LKT40019969): „Der Besuch eines Automatensalons ist nur Personen gestattet, die die Vollendung des achtzehnten Lebensjahres durch Vorlage eines amtlichen Lichtbildausweises nachgewiesen haben, …“ und „… diese Aufzeichnungen mindestens fünf Jahre aufzubewahren. Minderjährigen ist der Aufenthalt in einem Automatensalon für Glücksspielautomaten verboten.“
* **§ 14 Abs 4** (LKT40019969): „… dass die Glücksspielautomaten nur Personen, die die Vollendung des achtzehnten Lebensjahres im Sinne des Abs. 2 erster Satz nachgewiesen haben und die im Besitz einer gültigen Spielerkarte gemäß § 17 Abs. 1 und Abs. 2 sind, bedient werden können. Physischen Spielerkarten gemäß § 17 Abs. 1 und 2 sind im Falle der Erfüllung der Voraussetzungen gemäß § 17 Abs. 3a biometrische Erkennungsverfahren gleichgestellt.“
* **§ 14 Abs 5** (LKT40019969): „Personen in Dienstuniform ist der Zutritt zu Automatensalons nur in Ausübung ihres Dienstes gestattet. Die Geschäftsleitung darf hiervon in begründeten Einzelfällen Ausnahmen gestatten.“
* **§ 14 Abs 8** (LKT40019969): „Die Grundschulung hat für jeden Mitarbeiter im Sinne des ersten Satzes mindestens 32 Ausbildungsstunden, für besonders geschulte Mitarbeiter im Sinne des Abs. 10 jedoch mindestens 80 Ausbildungsstunden zu umfassen. Die vertiefenden regelmäßigen Schulungen sind von jedem Mitarbeiter im Sinne des ersten Satzes zumindest alle zwei Jahre in einem Ausmaß von mindestens acht Stunden, von besonders geschulten Mitarbeitern im Sinne des Abs. 10 jedoch jährlich in einem Ausmaß von mindestens 16 Stunden, zu besuchen.“
* **§ 14 Abs 10 lit d** (LKT40019969): „… oder verweigert der Spieler das Beratungsgespräch oder die Auskunft, ob eine Gefährdung seines Existenzminimums vorliegt, ist ihm die Teilnahme am Spiel mit sämtlichen vom Bewilligungsinhaber aufgestellten und betriebenen Glücksspielautomaten dauernd oder auf eine bestimmte Zeit zu untersagen oder die Anzahl der Spiele einzuschränken.“
* **§ 14 Abs 13 und 14** (LKT40019969): „Verletzt der Bewilligungsinhaber die ihm obliegenden Pflichten und beeinträchtigt der Spieler durch die deshalb unveränderte Teilnahme am Spiel sein konkretes Existenzminimum, haftet der Bewilligungsinhaber für die dadurch während der unveränderten Teilnahme am Spiel eintretenden Verluste.“ „Die Haftung gemäß Abs. 13 ist innerhalb von drei Jahren nach dem jeweiligen Verlust gerichtlich geltend zu machen. Die Haftung des Bewilligungsinhabers besteht nicht, sofern der Spieler bei seiner Befragung nicht offensichtlich unrichtige oder unvollständige Angaben macht.“

## Geltungsbeginn

Das Frühjahr 2020 (COVID-19-Gesetze) berührt keine Frist dieses Moduls, weil Verluste und Aufzeichnungen bis 9. Dezember 2024
`none` ergeben. Die Funktionen mit einem Tag antworten für Tage bis einschließlich 9. Dezember 2024 mit `none`. Die Fassung bis zum 9. Dezember 2024
(`LKT40012725`) galt auch für Einzelaufstellungen und schloss die Haftung zusätzlich aus, wenn dem Bewilligungsinhaber
nur leichte Fahrlässigkeit vorzuwerfen war; diese Fassung ist nicht modelliert.

## Lesarten

* **„nur Personen gestattet“** (Abs 2 und 4) nennt notwendige Bedingungen. Die Funktionen sagen deshalb höchstens, dass § 14
  dem Zutritt oder dem Spiel nicht entgegensteht; der Inhaber darf nach Abs 6 ohne Angabe von Gründen ausschließen.
* **Vollendung des 18. Lebensjahres:** mit Beginn des 18. Geburtstags (§ 903 ABGB, `Grundlagen/Lebensalter`).
* **Aufbewahrung „mindestens fünf Jahre“** (Abs 2): Der Text nennt keinen Beginn. Lesart: ab dem Tag der Aufzeichnung; der fünfte
  Jahrestag zählt noch mit. Nach Ablauf sagt § 14 nichts, ob gelöscht werden darf oder muss (Datenschutz nicht modelliert).
* **Vertiefung „alle zwei Jahre“ / „jährlich“** (Abs 8): Der Text sagt nicht, ob zwischen zwei Schulungen höchstens 24 (12) Monate
  liegen dürfen oder ob je Zwei-Jahres-Zeitraum (Kalenderjahr) eine genügt. Bis 24 (12) Monate `ja`; darüber bis zum doppelten
  Abstand `offen`; darüber `nein`.
* **Frist der Klage** (Abs 14): drei Jahre nach dem jeweiligen Verlust, Jahresfrist nach § 902 Abs 2 ABGB. Fällt das Ende auf einen
  Samstag, Sonntag oder Feiertag, rückt es auf den nächsten Werktag (§ 903 Satz 3 ABGB, Art 5 EuFrÜb; nach RS0017550 auch für
  Verjährungsfristen; Anwendung auf diese Frist). Beim Karfreitag bleibt es `offen` (siehe `Grundlagen/Fristende`).
* **Abs 14 Satz 2** („besteht nicht, sofern der Spieler bei seiner Befragung nicht offensichtlich unrichtige oder unvollständige Angaben macht“): Wörtlich genommen scheidet die
  Haftung aus, wenn die Angaben nicht offensichtlich unrichtig sind, also auch bei richtigen Angaben, was Abs 13 leer
  laufen ließe. Gelesen wird: Ohne Befragung und bei vollständigen, richtigen Angaben haftet der Inhaber. Bei unrichtigen oder
  unvollständigen Angaben ist offen, welche (offensichtliche oder nicht offensichtliche) die Haftung ausschließen. Zum
  gleichlautenden Satz in § 25 Abs 3 GSpG siehe `GSpG.Spielbank` (dort eine Lesart, offen im Issue 76).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt): Abs 14 Satz 2 (siehe Lesarten): Wörtlich genommen
schlösse der Satz auch bei richtigen Angaben die Haftung aus; das Modell folgt dem nicht.

## Befunde

* **Ohne Nachweis durch den Lichtbildausweis steht § 14 dem Spiel entgegen, auch mit Spielerkarte**
  (`krnt_spiel_ohne_ausweis_nie`).
* **Der Haftungssatz kann je nach Lesart Gegenteiliges bedeuten** (`krnt_haftung_falsche_angaben_offen`): Bei unrichtigen Angaben
  entscheidet das Modell nicht.
* **Die Frist für die Klage läuft je Verlust,** nicht ab dem ersten Verlust (`krnt_klagefrist_je_verlust`).

## Rechtsprechung

Abgefragt am 30. Dezember 2026: RIS-Normsuche „K-SGAG“ bei OGH, VwGH und VfGH (je kein Treffer), Wortsuche nach dem Gesetzestitel
bei VwGH (14 Treffer, die zehn neuesten gelesen oder durchsucht) und nach „K-SGAG“ beim LVwG (5 Treffer).
Zu § 14 Abs 14 keine Entscheidung gefunden, auch nicht mit der Wortsuche ‚offensichtlich unrichtige Angaben‘ (OGH, VwGH, VfGH kein
Treffer; LVwG zwei Treffer ohne die Wendung). LVwG Kärnten 28. 10. 2015, KLVwG-1059/11/2015, nennt das Warnsystem nach Abs 9 und 10
als Bewerbungsvoraussetzung; für die modellierten Regeln folgt daraus nichts. Die Lesarten sind Lesarten des Wortlauts.

## Nicht modelliert

* § 14 Abs 1 (Einrichtung des Zutrittssystems), Abs 6 (Ausschluss ohne Gründe), Abs 7 (Auswahl der Mitarbeiter), Abs 9 (Warnsystem
  als solches), Abs 15 (Selbstsperre) und Abs 16 (technische Hilfsmittel).
* § 14 Abs 8: die Zusammenarbeit mit einer Spielerschutzeinrichtung, die Inhalte der Schulung und der Bericht alle zwei Jahre.
* § 14 Abs 10 lit a bis c: Auskünfte, Beratungsgespräch und Befragung als Ablauf; nur die Folge nach lit d.
* § 14 Abs 13: die Höhe der Verluste. § 1489 ABGB und die Unterbrechung der Verjährung (§ 1497 ABGB).
* § 17 (Spielerkarte, biometrische Verfahren): als Eingabe.
* Die Übergangsbestimmung zur Einzelaufstellung (zulässig bis 30. Oktober 2025): nur Automatensalons sind modelliert.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 14 Abs 2, 4, 5, 8, 10, 13 und 14 K-SGAG: Zutritt, Spiel, Schulung, Sperre, Haftung | `krnt_spiel_ohne_ausweis_nie`, `krnt_haftung_falsche_angaben_offen`, `krnt_klagefrist_je_verlust`

namespace AustrianLawLean.KrntSpAG.Salon

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende

/-- Ab diesem Tag gilt § 14 in der modellierten Fassung (LGBl. Nr. 88/2024). -/
def giltAb : Datum := ⟨2024, 12, 10⟩

/-- Antwort für einen Tag nur ab `giltAb`, sonst `none`. -/
def abGiltAb {α : Type} (tag : Datum) (a : α) : Option α :=
  if Datum.le giltAb tag then some a else none

/-! ## Abs 2, 4 und 5: Zutritt und Spiel -/

/-- Ein Besucher am Tag des Besuchs. Die Tatsachen haben keine Voreinstellung. -/
structure Besucher where
  geburt : Datum
  /-- Vollendung des 18. Lebensjahres durch amtlichen Lichtbildausweis nach § 6 Abs 2 Z 1 FM-GwG nachgewiesen. -/
  ausweisNachgewiesen : Wertung
  /-- In Dienstuniform. -/
  uniform : Bool
  /-- Ausübung des Dienstes (nur bei Uniform von Bedeutung). -/
  imDienst : Wertung
  /-- Begründeter Einzelfall, in dem die Geschäftsleitung die Ausnahme gestattet hat. -/
  ausnahmeGestattet : Wertung
  /-- Gültige Spielerkarte nach § 17 Abs 1 und 2 oder gleichgestelltes biometrisches Verfahren. -/
  spielerkarteOderBiometrie : Wertung
  /-- Dem Spieler ist die Teilnahme untersagt (Abs 10 lit d) oder er hat sich selbst gesperrt (Abs 15). -/
  spielsperre : Wertung

/-- Die Vollendung des 18. Lebensjahres steht nach Alter und Ausweis fest. -/
def Besucher.volljaehrigNachgewiesen (b : Besucher) (tag : Datum) : Wertung :=
  Wertung.und (Wertung.ofBool (Datum.vollendetAmAnfang b.geburt tag 18)) b.ausweisNachgewiesen

/-- Die Uniformregel des Abs 5 steht nicht entgegen: keine Uniform, oder im Dienst, oder ausnahmsweise gestattet. -/
def Besucher.uniformOk (b : Besucher) : Wertung :=
  if b.uniform then Wertung.oder b.imDienst b.ausnahmeGestattet else .ja

/-- § 14 Abs 2 und 5: Steht das Gesetz dem Besuch nicht entgegen (notwendige Bedingungen)? Vor dem Geltungsbeginn der Fassung `none`. -/
def Besucher.zutrittNichtEntgegen (b : Besucher) (tag : Datum) : Option Wertung :=
  abGiltAb tag (Wertung.und (b.volljaehrigNachgewiesen tag) b.uniformOk)

/-- § 14 Abs 4, 5, 10 und 15: Steht das Gesetz dem Bedienen eines Glücksspielautomaten nicht entgegen? Eine Sperre steht entgegen. -/
def Besucher.spielNichtEntgegen (b : Besucher) (tag : Datum) : Option Wertung :=
  abGiltAb tag (Wertung.und (b.volljaehrigNachgewiesen tag)
    (Wertung.und b.spielerkarteOderBiometrie (Wertung.und b.uniformOk (Wertung.nicht b.spielsperre))))

/-- Ohne Nachweis durch den Ausweis steht § 14 Abs 4 dem Spiel entgegen, auch mit Spielerkarte und hohem Alter. -/
theorem krnt_spiel_ohne_ausweis_nie (b : Besucher) (h : b.ausweisNachgewiesen = .nein) (tag : Datum)
    (ht : Datum.le giltAb tag = true) : b.spielNichtEntgegen tag = some .nein := by
  cases hk : b.spielerkarteOderBiometrie <;> cases hu : b.uniformOk <;> cases hs : b.spielsperre <;>
    cases ha : Datum.vollendetAmAnfang b.geburt tag 18 <;>
    simp [Besucher.spielNichtEntgegen, Besucher.volljaehrigNachgewiesen, abGiltAb, ht, h, hk, hu, hs, ha, Wertung.und, Wertung.ofBool,
      Wertung.nicht]

/-- Am 14. Juni 2026 (17 Jahre) steht § 14 Abs 2 entgegen, am 18. Geburtstag (15. Juni) nicht mehr. -/
example :
    let b : Besucher := ⟨⟨2008, 6, 15⟩, .ja, false, .offen, .offen, .ja, .nein⟩
    b.zutrittNichtEntgegen ⟨2026, 6, 14⟩ = some .nein ∧ b.zutrittNichtEntgegen ⟨2026, 6, 15⟩ = some .ja ∧
    b.spielNichtEntgegen ⟨2026, 6, 15⟩ = some .ja ∧
    { b with spielsperre := .ja }.spielNichtEntgegen ⟨2026, 6, 15⟩ = some .nein ∧
    { b with spielsperre := .ja }.zutrittNichtEntgegen ⟨2026, 6, 15⟩ = some .ja := by
  decide +kernel

/-- Uniform außerhalb des Dienstes steht entgegen, außer die Geschäftsleitung hat die Ausnahme gestattet. Ohne Spielerkarte kein
Spiel, der Besuch bleibt unberührt. Vor dem 10. Dezember 2024 weiß das Modell es nicht. -/
example :
    let b (aus : Wertung) : Besucher := ⟨⟨1990, 1, 1⟩, .ja, true, .nein, aus, .nein, .nein⟩
    (b .nein).zutrittNichtEntgegen ⟨2026, 3, 2⟩ = some .nein ∧ (b .ja).zutrittNichtEntgegen ⟨2026, 3, 2⟩ = some .ja ∧
    (b .ja).spielNichtEntgegen ⟨2026, 3, 2⟩ = some .nein ∧
    (b .ja).zutrittNichtEntgegen ⟨2024, 12, 9⟩ = none ∧ (b .ja).zutrittNichtEntgegen ⟨2024, 12, 10⟩ = some .ja := by
  decide +kernel

/-! ## Abs 2: Aufzeichnungen mindestens fünf Jahre -/

/-- Letzter Tag der Mindestaufbewahrung: fünfter Jahrestag der Aufzeichnung (Lesart). -/
def aufbewahrungBis (aufgezeichnet : Datum) : Datum := Datum.plusJahre aufgezeichnet 5

/-- Verlangt § 14 Abs 2 am Tag `tag` noch, die Aufzeichnung zu haben? -/
def nochAufzubewahren (aufgezeichnet tag : Datum) : Option Bool :=
  abGiltAb aufgezeichnet (Datum.le tag (aufbewahrungBis aufgezeichnet))

/-- Eine Aufzeichnung vom 3. März 2025 ist bis einschließlich 3. März 2030 aufzubewahren; am 4. März nicht mehr nach § 14. -/
example : nochAufzubewahren ⟨2025, 3, 3⟩ ⟨2030, 3, 3⟩ = some true ∧ nochAufzubewahren ⟨2025, 3, 3⟩ ⟨2030, 3, 4⟩ = some false ∧
    aufbewahrungBis ⟨2028, 2, 29⟩ = ⟨2033, 2, 28⟩ ∧ nochAufzubewahren ⟨2024, 12, 9⟩ ⟨2025, 1, 1⟩ = none := by
  decide +kernel

/-! ## Abs 8: Schulung -/

/-- Mindeststunden der Grundschulung. -/
def grundschulungStunden (besonders : Bool) : Nat := if besonders then 80 else 32

/-- Genügt die Zahl der Ausbildungsstunden der Grundschulung? -/
def grundschulungGenuegt (besonders : Bool) (stunden : Nat) : Bool := decide (grundschulungStunden besonders ≤ stunden)

/-- Mindeststunden einer vertiefenden Schulung. -/
def vertiefungStunden (besonders : Bool) : Nat := if besonders then 16 else 8

/-- Höchster Abstand in Monaten, der unter jeder Lesart genügt. -/
def vertiefungAbstand (besonders : Bool) : Nat := if besonders then 12 else 24

/-- Vertiefende Schulung: `stunden` sind alle Vertiefungsstunden des Zeitraums (auch aus mehreren Teilen) bis zum Tag `aktuell`,
die vorige Schulung war am Tag `vorige`. -/
def vertiefungGenuegt (besonders : Bool) (stunden : Nat) (vorige aktuell : Datum) : Option Wertung :=
  abGiltAb aktuell
    (if stunden < vertiefungStunden besonders then .nein
     else if Datum.le aktuell (Datum.plusMonate vorige (vertiefungAbstand besonders)) then .ja
     else if Datum.le aktuell (Datum.plusMonate vorige (2 * vertiefungAbstand besonders)) then .offen
     else .nein)

/-- Grenzen: 32 bzw. 80 Stunden Grundschulung, 8 bzw. 16 Stunden Vertiefung, 24 bzw. 12 Monate nach der vorigen. -/
example :
    grundschulungGenuegt false 32 = true ∧ grundschulungGenuegt false 31 = false ∧
    grundschulungGenuegt true 80 = true ∧ grundschulungGenuegt true 79 = false ∧
    vertiefungGenuegt false 8 ⟨2025, 3, 3⟩ ⟨2027, 3, 3⟩ = some .ja ∧
    vertiefungGenuegt false 7 ⟨2025, 3, 3⟩ ⟨2027, 3, 3⟩ = some .nein ∧
    vertiefungGenuegt false 8 ⟨2025, 3, 3⟩ ⟨2027, 3, 4⟩ = some .offen ∧
    vertiefungGenuegt false 8 ⟨2025, 3, 3⟩ ⟨2029, 3, 3⟩ = some .offen ∧
    vertiefungGenuegt false 8 ⟨2025, 3, 3⟩ ⟨2029, 3, 4⟩ = some .nein ∧
    vertiefungGenuegt true 16 ⟨2025, 3, 3⟩ ⟨2026, 3, 3⟩ = some .ja ∧
    vertiefungGenuegt true 15 ⟨2025, 3, 3⟩ ⟨2026, 3, 3⟩ = some .nein ∧
    vertiefungGenuegt true 16 ⟨2025, 3, 3⟩ ⟨2026, 3, 4⟩ = some .offen ∧
    vertiefungGenuegt true 16 ⟨2025, 3, 3⟩ ⟨2027, 3, 4⟩ = some .nein ∧
    vertiefungGenuegt false 8 ⟨2022, 3, 3⟩ ⟨2024, 3, 3⟩ = none := by
  decide +kernel

/-- Was besonders geschulten Mitarbeitern als Grundschulung genügt, genügt auch den übrigen. -/
theorem krnt_grundschulung_besonders (stunden : Nat) (h : grundschulungGenuegt true stunden = true) :
    grundschulungGenuegt false stunden = true := by
  simp [grundschulungGenuegt, grundschulungStunden] at h ⊢
  omega

example : grundschulungGenuegt false 80 = true := krnt_grundschulung_besonders 80 (by decide)

/-! ## Abs 10 lit d: Sperre oder Einschränkung -/

/-- Ist dem Spieler nach Abs 10 lit d die Teilnahme zu untersagen oder die Zahl der Spiele einzuschränken? `bestaetigt`:
Beratungsgespräch und Befragung bestätigen die begründete Annahme; `verweigert`: der Spieler verweigert das Gespräch oder die Auskunft.
Beides setzt voraus, dass die begründete Annahme nach Abs 10 entstanden ist (`annahme`). -/
def sperreOderEinschraenkung (annahme bestaetigt verweigert : Wertung) : Wertung :=
  Wertung.und annahme (Wertung.oder bestaetigt verweigert)

/-- Wer das Gespräch verweigert, ist zu sperren oder einzuschränken, auch ohne Bestätigung. -/
theorem krnt_verweigerung_genuegt (bestaetigt : Wertung) : sperreOderEinschraenkung .ja bestaetigt .ja = .ja := by
  cases bestaetigt <;> rfl

example : sperreOderEinschraenkung .ja .nein .ja = .ja := krnt_verweigerung_genuegt .nein

example : sperreOderEinschraenkung .nein .ja .ja = .nein ∧ sperreOderEinschraenkung .ja .nein .nein = .nein ∧
    sperreOderEinschraenkung .ja .offen .nein = .offen := by
  decide

/-! ## Abs 13 und 14: Haftung für Verluste -/

/-- Was der Spieler bei der Befragung angegeben hat. -/
inductive Angaben where
  | nichtBefragt
  | richtigUndVollstaendig
  | unrichtigNichtOffensichtlich
  | offensichtlichUnrichtig
  deriving DecidableEq, Repr

/-- § 14 Abs 14 Satz 2 („unrichtige oder unvollständige Angaben“, beide Arten unter `unrichtig…`): Steht der Haftung nichts entgegen? `offen` bei unrichtigen Angaben (Lesart im Kopf). -/
def angabenHindernNicht : Angaben → Wertung
  | .nichtBefragt | .richtigUndVollstaendig => .ja
  | .unrichtigNichtOffensichtlich | .offensichtlichUnrichtig => .offen

/-- Ein Verlust und seine Umstände. -/
structure Verlust where
  tag : Datum
  /-- Der Bewilligungsinhaber hat die ihm obliegenden Pflichten verletzt. -/
  pflichtVerletzt : Wertung
  /-- Der Spieler beeinträchtigt durch die deshalb unveränderte Teilnahme sein konkretes Existenzminimum, und der Verlust
  trat dadurch während dieser Teilnahme ein. -/
  existenzminimumDadurch : Wertung
  angaben : Angaben

/-- § 14 Abs 13 und 14: Haftet der Bewilligungsinhaber dem Grunde nach für den Verlust (ohne die Frist)? Für Verluste vor der
Fassung `none`. -/
def Verlust.haftet (v : Verlust) : Option Wertung :=
  abGiltAb v.tag (Wertung.und v.pflichtVerletzt (Wertung.und v.existenzminimumDadurch (angabenHindernNicht v.angaben)))

/-- Bei unrichtigen Angaben ist nie sicher, dass der Inhaber haftet, und nie sicher, dass er nicht haftet, solange die übrigen
Voraussetzungen erfüllt sind. -/
theorem krnt_haftung_falsche_angaben_offen (v : Verlust) (hp : v.pflichtVerletzt = .ja)
    (he : v.existenzminimumDadurch = .ja)
    (ha : v.angaben = .offensichtlichUnrichtig ∨ v.angaben = .unrichtigNichtOffensichtlich)
    (ht : Datum.le giltAb v.tag = true) : v.haftet = some .offen := by
  rcases ha with ha | ha <;> simp [Verlust.haftet, abGiltAb, ht, hp, he, ha, angabenHindernNicht, Wertung.und]

example : (Verlust.mk ⟨2025, 5, 5⟩ .ja .ja .offensichtlichUnrichtig).haftet = some .offen :=
  krnt_haftung_falsche_angaben_offen _ rfl rfl (Or.inl rfl) (by decide +kernel)

example : (Verlust.mk ⟨2025, 5, 5⟩ .ja .ja .richtigUndVollstaendig).haftet = some .ja ∧
    (Verlust.mk ⟨2025, 5, 5⟩ .ja .ja .nichtBefragt).haftet = some .ja ∧
    (Verlust.mk ⟨2025, 5, 5⟩ .nein .ja .richtigUndVollstaendig).haftet = some .nein ∧
    (Verlust.mk ⟨2025, 5, 5⟩ .ja .nein .offensichtlichUnrichtig).haftet = some .nein ∧
    (Verlust.mk ⟨2024, 12, 9⟩ .ja .ja .nichtBefragt).haftet = none := by
  decide +kernel

/-- § 14 Abs 14 Satz 1: Ist die gerichtliche Geltendmachung am Tag `tag` noch rechtzeitig? Bis zum dritten Jahrestag, oder, wenn
dieser ein freier Tag ist, bis zum nächsten Werktag (§ 903 Satz 3 ABGB, Art 5 EuFrÜb). -/
def klageRechtzeitig (k : Fristkalender) (verlust tag : Datum) : Option Wertung :=
  abGiltAb verlust
    (let rechnerisch := (Datum.plusJahre verlust 3).toTag
     (Regel.zivilrecht.ende k rechnerisch).rechtzeitig tag.toTag)

/-- Zwei Verluste desselben Spielers haben je ihre eigene Frist: am 5. Mai 2028 ist der Verlust vom 5. Mai 2025 noch
rechtzeitig geltend zu machen, der vom 4. Mai 2025 nicht mehr. -/
theorem krnt_klagefrist_je_verlust :
    klageRechtzeitig (argKalender .offen) ⟨2025, 5, 5⟩ ⟨2028, 5, 5⟩ = some .ja ∧
    klageRechtzeitig (argKalender .offen) ⟨2025, 5, 4⟩ ⟨2028, 5, 5⟩ = some .nein := by
  decide +kernel

/-- Ende an einem Sonntag (16. Jänner 2028): am Montag noch `ja`, am Dienstag `nein`. -/
example : klageRechtzeitig (argKalender .offen) ⟨2025, 1, 16⟩ ⟨2028, 1, 16⟩ = some .ja ∧
    klageRechtzeitig (argKalender .offen) ⟨2025, 1, 16⟩ ⟨2028, 1, 17⟩ = some .ja ∧
    klageRechtzeitig (argKalender .offen) ⟨2025, 1, 16⟩ ⟨2028, 1, 18⟩ = some .nein ∧
    klageRechtzeitig (argKalender .offen) ⟨2024, 12, 9⟩ ⟨2027, 1, 1⟩ = none := by
  decide +kernel

end AustrianLawLean.KrntSpAG.Salon
