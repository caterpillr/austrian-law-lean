import AustrianLawLean.WrBuG.Betrieb

/-!
# Wiener Buschenschankgesetz: Heurigengebiete, Feste, zusätzlicher Standort und Nachbarschutz (§§ 4, 5, 7 WrBuG)

Quelle: RIS, Landesrecht konsolidiert Wien, Fassung vom 25. Dezember 2026, Gesetzesnummer 20000297:
§ 4 (`LWI40016048`, seit 1. 4. 2023), § 5 (`LWI40005439`, seit 25. 10. 2013), § 7 (`LWI40013321`, seit 19. 2. 2019).

§ 4 Abs 1: „Der Buschenschank darf nur in einem Heurigengebiet (Abs. 4) und -unbeschadet der Abs. 2, 3a und 3e - nur
im Betriebsstandort oder auf anderen Betriebsflächen ausgeübt werden, wenn diese zum landwirtschaftlichen Betrieb des
Buschenschenkers gehören.“
§ 4 Abs 3a: „… haben die Buschenschenker spätestens drei Wochen vor Beginn dieser besonderen Gelegenheit beim
Magistrat anzumelden.“
§ 4 Abs 3e: „… zwischen 1. Februar und 30. November an vier Tagen in der Kalenderwoche sowie zusätzlich an Feiertagen
in der Zeit zwischen 8.00 Uhr und 23.00 Uhr …“, „… ausschließlich im Freien auf einer 1.000 m2 nicht übersteigenden
Fläche ausgeübt werden.“
§ 5 Abs 1: „Der Buschenschank darf zur gleichen Zeit - ausgenommen in den Fällen des § 4 Abs. 3a und 3e - nur in einem
Standort ausgeübt werden.“
§ 7 Abs 4: „Wenn die Nachbarschaft durch die Ausübung eines Buschenschankes wiederholt in unzumutbarer Weise
belästigt wurde, kann der Magistrat im Einzelfall einen späteren Beginn oder ein früheres Ende der Ausschankzeit
vorschreiben.“

## Rechtsprechung

Abgefragt am 25. Dezember 2026: VwGH nach der Norm „BuschenschankG Wr“ (17 Treffer, alle angesehen). Zu § 7 Abs 4,
ergangen vor der heutigen Fassung:
* VwGH 19. 6. 1996, 95/01/0233 (ECLI:AT:VWGH:1996:1995010233.X01): Eine schon eingetretene Erkrankung des Nachbarn ist
  nicht Voraussetzung der Unzumutbarkeit.
* VwGH 19. 6. 1996, 95/01/0233 (ECLI:AT:VWGH:1996:1995010233.X05): Die Belästigung auch nur eines einzigen Nachbarn
  rechtfertigt die Vorschreibung.
* VwGH 17. 9. 1986, 84/01/0032 (ECLI:AT:VWGH:1986:1984010032.X01): Eine nicht befristete Beschränkung der
  Ausschankzeit gilt über das Ausschankjahr hinaus bis zu ihrem Widerruf.
Zu § 4 Abs 4: VwGH 10. 4. 1984, 83/04/0295 (ECLI:AT:VWGH:1984:1983040295.X05) betrifft das Gewerberecht.

## Lesarten

* **Heurigengebiet (§ 4 Abs 4).** Nur der 19. Bezirk zählt ganz. In den anderen genannten Bezirken sind es Teile
  (Katastralgemeinden oder Gebiete westlich der Verbindungsbahn); ob eine Lage dazugehört, ist Eingabe.
* **‚Vier Tage in der Kalenderwoche‘ (§ 4 Abs 3e).** Feiertage (nach dem ARG) zählen nicht zu den vier Tagen.
* **Zeiten.** Beide Grenzen (8.00 und 23.00 Uhr) sind eingeschlossen; der Wortlaut sagt dazu nichts.
* **Befugnis (§ 7 Abs 4).** „kann“ gibt keine Pflicht; das Ergebnis heißt nur, ob die Vorschreibung offensteht.

## Geltungsbeginn

Jede Funktion nimmt einen Stichtag und gibt vor dem Inkrafttreten der angewendeten Fassung `none`.

## Befunde

* **Vier Tage plus Feiertage.** In einer Woche mit Feiertag kann der zusätzliche Standort an mehr als vier Tagen offen
  sein (`fuenf_tage_mit_feiertag`).

## Nicht modelliert

* § 4 Abs 2 (Ersatzräume) außer der Voraussetzung des Mangels, Abs 3 (bau-, gesundheits- und feuerpolizeiliche
  Anforderungen), Abs 3b bis 3d (Untersagung), Abs 3f (Inhalt der Anmeldung) und 3g (andere Rechtsvorschriften).
* § 7 Abs 1 und 2 (Verordnung, siehe `WrBuG.Ausschank`; Verlängerung im Einzelfall), Abs 3 (Schließen, Gäste),
  Abs 4a bis 4d (wer Nachbar ist, Maßstab, später zugezogene Nachbarn, Widerruf).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 4, 5, 7 WrBuG | `fuenf_tage_mit_feiertag`, `standort_grenzen`

namespace AustrianLawLean.WrBuG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Buschenschank

/-! ## Heurigengebiete und Standort (§ 4 Abs 1, 2 und 4, § 5 Abs 1) -/

/-- § 4 Abs 4: Liegt die Lage in einem Heurigengebiet? `imTeilgebiet` sagt, ob sie in dem im Gesetz genannten Teil des
    Bezirks liegt; der 19. Bezirk zählt ganz. -/
def heurigengebiet (stichtag : Datum) (bezirk : Nat) (imTeilgebiet : Wertung := .offen) : Option Wertung :=
  abFassung ⟨2023, 4, 1⟩ stichtag
    (if bezirk = 19 then .ja
     else if bezirk ∈ [10, 16, 17, 18, 21, 22, 23] then imTeilgebiet else .nein)

/-- § 4 Abs 1 und 2: Regelstandort: im Heurigengebiet und im Betriebsstandort oder auf betriebseigenen Flächen; wer
    nachweist, dass ihm eigene geeignete Betriebsräume fehlen, darf für diese Dauer auch andere Räume in einem
    Heurigengebiet nutzen. -/
def regelstandortZulaessig (stichtag : Datum) (imGebiet : Wertung) (betrieblich eigeneRaeumeFehlen : Bool) : Option Wertung :=
  abFassung ⟨2023, 4, 1⟩ stichtag (Wertung.und imGebiet (Wertung.ofBool (betrieblich || eigeneRaeumeFehlen)))

/-- § 5 Abs 1: Zur selben Zeit nur ein Standort, außer in den Fällen des § 4 Abs 3a (Feste) und 3e (Weingarten). -/
def zweiterStandortZulaessig (stichtag : Datum) (fest weingarten : Bool) : Option Bool :=
  abFassung ⟨2013, 10, 25⟩ stichtag (fest || weingarten)

/-! ## Feste (§ 4 Abs 3a) -/

/-- § 4 Abs 3a: Anmeldung spätestens drei Wochen (21 Tage) vor Beginn der besonderen Gelegenheit, mit offener Lesart an
    freien Tagen. -/
def festAnmeldungRechtzeitig (beginn anmeldung : Datum) : Option Wertung :=
  abFassung ⟨2023, 4, 1⟩ beginn (rueckwaertsRechtzeitig beginn 21 anmeldung)

/-! ## Zusätzlicher Standort im Weingarten (§ 4 Abs 3e) -/

/-- § 4 Abs 3e: Datum zwischen 1. Februar und 30. November (beide eingeschlossen)? -/
def inSaison (tag : Datum) : Bool := decide (2 ≤ tag.monat) && decide (tag.monat ≤ 11)

/-- § 4 Abs 3e: Ein Ausschank am `tag` zur Minute `t` (seit Mitternacht) auf `flaecheQm` Quadratmetern. -/
structure Weingartenausschank where
  tag : Datum
  t : Nat
  flaecheQm : Nat
  imFreien : Bool
  eigenerWeinOderObstgarten : Bool
  imHeurigengebiet : Wertung := .offen
  deriving Repr, DecidableEq

/-- § 4 Abs 3e erster Satz (ohne die Wochentage, siehe `wochentageZulaessig`, und ohne die Anmeldung). -/
def weingartenAusschankZulaessig (a : Weingartenausschank) : Option Wertung :=
  abFassung ⟨2023, 4, 1⟩ a.tag
    (Wertung.und a.imHeurigengebiet (Wertung.ofBool
      (inSaison a.tag && decide (uhr 8 0 ≤ a.t) && decide (a.t ≤ uhr 23 0) && decide (a.flaecheQm ≤ 1000) &&
        a.imFreien && a.eigenerWeinOderObstgarten)))

/-- § 4 Abs 3e: Sind die Ausschanktage einer Kalenderwoche zulässig? Höchstens vier Tage, die keine Feiertage sind.
    Die Liste enthält jeden Tag höchstens einmal und nur Tage derselben Woche; vor dem Jahr 2000 rechnet der Kalender
    nicht (`none`). -/
def wochentageZulaessig (stichtag : Datum) (tage : List Datum) : Option Bool :=
  if stichtag.jahr < 2000 then none
  else abFassung ⟨2023, 4, 1⟩ stichtag
    (decide ((tage.filter fun d => !(ARG.Feiertage.istFeiertag d)).length ≤ 4))

/-- § 4 Abs 3e letzter Satz: Anmeldung spätestens drei Wochen vor Beginn. -/
def weingartenAnmeldungRechtzeitig (beginn anmeldung : Datum) : Option Wertung :=
  abFassung ⟨2023, 4, 1⟩ beginn (rueckwaertsRechtzeitig beginn 21 anmeldung)

/-! ## Nachbarschutz (§ 7 Abs 4) -/

/-- § 7 Abs 4: Steht dem Magistrat die Vorschreibung eines späteren Beginns oder früheren Endes offen? Es braucht
    mindestens einen betroffenen Nachbarn (VwGH 95/01/0233), wiederholte Belästigung und Unzumutbarkeit. -/
def vorschreibungOffensteht (stichtag : Datum) (betroffeneNachbarn : Nat) (wiederholt : Bool)
    (unzumutbar : Wertung := .offen) : Option Wertung :=
  abFassung ⟨2019, 2, 19⟩ stichtag
    (Wertung.und (Wertung.ofBool (decide (1 ≤ betroffeneNachbarn) && wiederholt)) unzumutbar)

/-! ## Sätze und Beispiele -/

/-- § 4 Abs 4: Der 19. Bezirk ganz, der 1. gar nicht, die übrigen genannten nach Lage. -/
theorem standort_grenzen : heurigengebiet ⟨2026, 6, 1⟩ 19 .nein = some .ja ∧
    heurigengebiet ⟨2026, 6, 1⟩ 1 .ja = some .nein ∧ heurigengebiet ⟨2026, 6, 1⟩ 21 = some .offen ∧
    heurigengebiet ⟨2026, 6, 1⟩ 10 .ja = some .ja ∧ heurigengebiet ⟨2023, 3, 31⟩ 19 = none ∧
    regelstandortZulaessig ⟨2026, 6, 1⟩ .ja false false = some .nein ∧
    regelstandortZulaessig ⟨2026, 6, 1⟩ .ja false true = some .ja ∧
    regelstandortZulaessig ⟨2026, 6, 1⟩ .nein true true = some .nein ∧
    zweiterStandortZulaessig ⟨2026, 6, 1⟩ false false = some false ∧
    zweiterStandortZulaessig ⟨2026, 6, 1⟩ false true = some true := by decide

/-- § 4 Abs 3a: Fest ab Samstag, 4. Juli 2026: spätestens am Samstag, 13. Juni; der vorangehende Werktag ist Freitag,
    der 12. Juni. -/
theorem fest_frist_grenzen : festAnmeldungRechtzeitig ⟨2026, 7, 4⟩ ⟨2026, 6, 12⟩ = some .ja ∧
    festAnmeldungRechtzeitig ⟨2026, 7, 4⟩ ⟨2026, 6, 13⟩ = some .offen ∧
    festAnmeldungRechtzeitig ⟨2026, 7, 4⟩ ⟨2026, 6, 14⟩ = some .nein ∧
    weingartenAnmeldungRechtzeitig ⟨2023, 3, 31⟩ ⟨2023, 3, 1⟩ = none := by decide +kernel

/-- § 4 Abs 3e: Saison 1. Februar bis 30. November, 8 bis 23 Uhr, höchstens 1 000 m². -/
theorem weingarten_grenzen :
    weingartenAusschankZulaessig ⟨⟨2026, 2, 1⟩, uhr 8 0, 1000, true, true, .ja⟩ = some .ja ∧
    weingartenAusschankZulaessig ⟨⟨2026, 1, 31⟩, uhr 8 0, 1000, true, true, .ja⟩ = some .nein ∧
    weingartenAusschankZulaessig ⟨⟨2026, 11, 30⟩, uhr 23 0, 1000, true, true, .ja⟩ = some .ja ∧
    weingartenAusschankZulaessig ⟨⟨2026, 12, 1⟩, uhr 12 0, 1, true, true, .ja⟩ = some .nein ∧
    weingartenAusschankZulaessig ⟨⟨2026, 5, 1⟩, uhr 7 59, 1000, true, true, .ja⟩ = some .nein ∧
    weingartenAusschankZulaessig ⟨⟨2026, 5, 1⟩, uhr 23 1, 1000, true, true, .ja⟩ = some .nein ∧
    weingartenAusschankZulaessig ⟨⟨2026, 5, 1⟩, uhr 12 0, 1001, true, true, .ja⟩ = some .nein ∧
    weingartenAusschankZulaessig ⟨⟨2026, 5, 1⟩, uhr 12 0, 100, false, true, .ja⟩ = some .nein ∧
    weingartenAusschankZulaessig ⟨⟨2026, 5, 1⟩, uhr 12 0, 100, true, true, .offen⟩ = some .offen := by decide

/-- § 4 Abs 3e: In der Woche mit Fronleichnam (4. Juni 2026) sind Montag bis Freitag, also fünf Tage, zulässig; ohne
    Feiertag (Woche ab 8. Juni) sind fünf zu viel. -/
theorem fuenf_tage_mit_feiertag :
    wochentageZulaessig ⟨2026, 6, 1⟩ [⟨2026, 6, 1⟩, ⟨2026, 6, 2⟩, ⟨2026, 6, 3⟩, ⟨2026, 6, 4⟩, ⟨2026, 6, 5⟩] = some true ∧
    wochentageZulaessig ⟨2026, 6, 8⟩ [⟨2026, 6, 8⟩, ⟨2026, 6, 9⟩, ⟨2026, 6, 10⟩, ⟨2026, 6, 11⟩, ⟨2026, 6, 12⟩] = some false ∧
    wochentageZulaessig ⟨2026, 6, 8⟩ [⟨2026, 6, 8⟩, ⟨2026, 6, 9⟩, ⟨2026, 6, 10⟩, ⟨2026, 6, 11⟩] = some true := by decide +kernel

/-- § 7 Abs 4: Ein Nachbar genügt; ohne Wiederholung oder ohne Nachbar steht nichts offen. -/
theorem nachbarschutz : vorschreibungOffensteht ⟨2026, 1, 1⟩ 1 true .ja = some .ja ∧
    vorschreibungOffensteht ⟨2026, 1, 1⟩ 0 true .ja = some .nein ∧
    vorschreibungOffensteht ⟨2026, 1, 1⟩ 5 false .ja = some .nein ∧
    vorschreibungOffensteht ⟨2026, 1, 1⟩ 1 true = some .offen ∧
    vorschreibungOffensteht ⟨2019, 2, 18⟩ 1 true .ja = none := by decide

end AustrianLawLean.WrBuG
