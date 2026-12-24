import AustrianLawLean.AVG.Fristen
import AustrianLawLean.VStG.Verjaehrung
import AustrianLawLean.Grundlagen.FristendeWerktag

/-!
# Luftfahrtgesetz: Verwaltungsstrafen und Verfall bei Drohnen (§ 169 LFG, § 17 und § 24 VStG)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Luftfahrtgesetz (LFG, Gesetzesnummer 10011306): § 169 (`NOR40280178`; zuletzt geändert
durch BGBl. I Nr. 80/2026 mit Wirkung ab 1. September 2026, Fassung unverändert bis zum Stichtag, eine kundgemachte spätere Fassung gibt es nicht).
Verwaltungsstrafgesetz 1991 (VStG, Gesetzesnummer 10005770): § 17 (`NOR12063099`), § 24 (`NOR40280807`).

**Rahmen.** § 169 Abs 1 LFG stellt das Zuwiderhandeln gegen das LFG, gegen Verordnungen auf Grund des LFG, gegen Bescheide, gegen Anordnungen der
Flugsicherung und gegen eine Reihe unmittelbar anwendbarer Verordnungen der Union unter Strafe; für Drohnen sind das insbesondere die Durchführungsverordnung
(EU) 2019/947 (Betrieb unbemannter Luftfahrzeuge) und die delegierte Verordnung (EU) 2019/945 (Drohnensysteme), außerdem Verordnung (EU) 2018/1139 (Grundverordnung) und
die Durchführungsverordnung (EU) 2021/664 (U-Space). Diese Verordnungen stehen nicht im RIS-Bundesrecht und sind nicht modelliert; hier steht nur der Strafrahmen,
nicht der Tatbestand.

Zitate:
* **§ 169 Abs 1 LFG:** „Wer 1. diesem Bundesgesetz, 2. den auf Grund dieses Bundesgesetzes erlassenen Verordnungen, 3. folgenden unionsrechtlichen Verordnungen in
  der jeweils geltenden Fassung: […] gg) der Durchführungsverordnung (EU) 2019/947 über die Vorschriften und Verfahren für den Betrieb unbemannter
  Luftfahrzeuge, 4. den auf Grund der in Z 1 bis 3 genannten Normen erlassenen Bescheide und den darin enthaltenen Auflagen, 5. den Anordnungen der
  Flugsicherungsorgane oder 6. den in den auf Grund luftfahrtrechtlicher Bestimmungen zu erstellenden Handbüchern festgelegten oder genehmigten
  sicherheitsrelevanten Verfahren und Vorgaben zuwiderhandelt oder zuwiderzuhandeln versucht, begeht, wenn nicht ein gerichtlich strafbarer Tatbestand vorliegt,
  eine Verwaltungsübertretung und ist von der Bezirksverwaltungsbehörde mit einer Geldstrafe bis zu 22 000 Euro zu bestrafen. Liegen erschwerende Umstände vor,
  so kann neben einer Geldstrafe auch eine Freiheitsstrafe bis zu sechs Wochen verhängt werden. In Fällen der gewerbsmäßigen Beförderung von Personen ohne die nach
  § 102 erforderlichen Bewilligungen ist eine Geldstrafe von mindestens 3 630 Euro, bei Verwaltungsübertretungen gemäß Z 3 lit. s und t ist eine Geldstrafe von
  mindestens 1 000 Euro, zu verhängen. Sofern unbemannte Luftfahrzeuge den Gegenstand einer Verwaltungsübertretung bilden, können diese unbemannten Luftfahrzeuge
  unter den Voraussetzungen des § 17 des Verwaltungsstrafgesetzes 1991 – VStG, BGBl. Nr. 52/1991, für verfallen erklärt werden.“
* **§ 169 Abs 2 LFG:** „Auf Zuwiderhandlungen, die von Angehörigen des Bundesheeres in Ausübung des Dienstes begangen werden, findet Abs. 1 keine Anwendung.“
* **§ 169 Abs 3 LFG:** „Verwaltungsübertretungen nach Abs. 1 sind auch strafbar, wenn sie bei der Verwendung eines Luftfahrzeuges österreichischer
  Staatszugehörigkeit (§ 15) oder eines Luftfahrzeuges, welches von einem österreichischen Luftverkehrsunternehmen (§ 101) eingesetzt wird, im Ausland begangen
  werden und nicht bereits eine Strafverfolgung durch eine ausländische Behörde eingeleitet wurde.“
* **§ 169 Abs 4 LFG:** „Liegt kein Verdacht auf eine vorsätzliche oder grob fahrlässige Begehung einer Verwaltungsübertretung vor, so ist ein Verfahren wegen einer
  Verwaltungsübertretung gegen eine Person nicht einzuleiten, wenn der Verdacht ausschließlich auf Grund einer von dieser Person erstatteten Meldung eines
  Ereignisses gemäß § 136 bekannt geworden ist.“
* **§ 169 Abs 5 Satz 1 und 4 LFG:** „Die Bezirksverwaltungsbehörde kann vom Halter oder von der Halterin eines nach dem Kennzeichen bestimmten Zivilluftfahrzeuges oder
  vom Betreiber oder von der Betreiberin eines nach der Registrierungsnummer bestimmten unbemannten Luftfahrzeuges Auskünfte darüber verlangen, wer dieses
  Luftfahrzeug oder unbemannte Luftfahrzeug zu einem bestimmten Zeitpunkt als verantwortlicher Pilot im Fluge verwendet hat. […] Die Auskunft ist unverzüglich, im
  Falle einer schriftlichen Aufforderung binnen zwei Wochen nach Zustellung zu erteilen.“
* **§ 17 Abs 1 VStG:** „Sofern die Verwaltungsvorschriften nicht anderes bestimmen, dürfen nur Gegenstände für verfallen erklärt werden, die im Eigentum des Täters oder
  eines Mitschuldigen stehen oder ihnen vom Verfügungsberechtigten überlassen worden sind, obwohl dieser hätte erkennen müssen, daß die Überlassung des
  Gegenstandes der Begehung einer mit Verfall bedrohten Verwaltungsübertretung dienen werde.“
* **§ 24 Satz 1 VStG:** „Soweit sich aus diesem Bundesgesetz nicht anderes ergibt, gilt das AVG auch im Verwaltungsstrafverfahren.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "LFG §169" --gericht Vwgh` und `--gericht Justiz`: 0 Treffer. Beim Bundesverwaltungsgericht gibt es zu § 169 LFG zehn Entscheidungstexte
(Suche nach „LFG §169“, `--gericht Bvwg`), aber keinen Rechtssatz; sie betreffen nach den angegebenen Normen vor allem die Zuverlässigkeit nach § 139a LFG. Eine Entscheidung
mit Zahlen und gefestigter Linie zur Drohnenstrafe wurde nicht gefunden; **kein Praxisfall**. Der Strafrahmen ist Gesetzeswortlaut, keine Rechtsprechung.

## Annahmen (Lesart)

* **Beträge in Cent.** 22 000 Euro sind 2 200 000 Cent, 3 630 Euro 363 000 Cent, 1 000 Euro 100 000 Cent.
* **Frist der Auskunft.** § 169 Abs 5 nennt „binnen zwei Wochen nach Zustellung“, aber keine Rechenregel. Das Modell wendet § 32 AVG an (Wochenfrist: derselbe Wochentag
  zwei Wochen später, Verschiebung bei Samstag, Sonntag, Feiertag nach § 33 Abs 2 AVG), weil § 24 Satz 1 VStG das AVG im Verwaltungsstrafverfahren für anwendbar
  erklärt. Ob die Auskunftspflicht nach Abs 5 eine Frist des Verwaltungsstrafverfahrens im Sinn des § 32 AVG ist, ist **Lesart**; Rechtsprechung dazu wurde nicht
  gefunden (siehe oben). Die freien Tage liefert `Grundlagen.Fristende.werktagAvg` für jedes Jahr (§ 7 Abs 2 ARG, Karfreitag, 24. Dezember seit 1. 3. 2013).
* **Mehrere Straftaten, Strafbemessung.** Wie die Behörde innerhalb des Rahmens bemisst (§ 19 VStG), ist nicht modelliert; das Modell prüft nur, ob eine Strafe im
  Rahmen liegt. Die Ersatzfreiheitsstrafe (§ 16 VStG) ist nicht modelliert.

## Befunde

* `hoechstbetrag_immer_22000`: Die Obergrenze der Geldstrafe beträgt in jedem Tatbestand 22 000 Euro; erschwerende Umstände erhöhen sie nicht, sie lassen nur zusätzlich
  eine Freiheitsstrafe bis sechs Wochen zu (`freiheitsstrafe_nur_bei_erschwerung`, `erschwerung_aendert_geldrahmen_nicht`).
* `mindest_nie_ueber_hoechst`: Jeder Rahmen ist ausfüllbar (Mindest nie über Höchst).
* `gericht_geht_vor`: Liegt ein gerichtlich strafbarer Tatbestand vor, gibt § 169 Abs 1 keinen Rahmen; ebenso nicht bei Soldaten im Dienst (Abs 2): beides ist ein eigenes
  Ergebnis, nicht „straflos“.
* `verfall_nur_bei_eigentum_oder_ueberlassung`: Eine Drohne kann nur für verfallen erklärt werden, wenn sie dem Täter oder einem Mitschuldigen gehört oder ihm überlassen
  wurde, obwohl der Verfügungsberechtigte die Verwendung für die Tat erkennen musste. Eine geliehene Drohne, bei der der Verleiher nichts erkennen konnte, ist nicht verfallsfähig (§ 17 Abs 1 VStG).
* `auskunft_zwei_wochen`: Die Auskunft ist bei schriftlicher Aufforderung bis zum Ende der Frist von zwei Wochen nach Zustellung zu erteilen, sonst unverzüglich.

## Nicht modelliert

* Der Tatbestand im Einzelnen (die Verordnungen der Union), Verschulden, Strafbemessung (§ 19 VStG), Ersatzfreiheitsstrafe, Strafverfügung und Organstrafverfügung (siehe
  `VStG.Strafverfahren`), Verfolgungs- und Strafbarkeitsverjährung (siehe `VStG.Verjaehrung`; `LFG` hat keine eigene Verjährungsfrist), Verfall von Gegenständen mit Pfandrecht (§ 17 Abs 2
  VStG), Zuständigkeit der Bezirksverwaltungsbehörde im Einzelnen, Auskunft des Zivilflugplatzhalters (Abs 6), Verzeichnis der Bestrafungen (§ 170) und die Verfassungsbestimmung des Abs 5.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 169 LFG mit §§ 17, 24 VStG (Strafrahmen bis 22 000 Euro, Freiheitsstrafe nur bei Erschwerung, Verfall, Selbstanzeige, Auskunftsfrist) | `hoechstbetrag_immer_22000`, `erschwerung_aendert_geldrahmen_nicht`, `freiheitsstrafe_nur_bei_erschwerung`, `mindest_nie_ueber_hoechst`, `gericht_geht_vor`, `verfall_nur_bei_eigentum_oder_ueberlassung`, `meldung_schuetzt_nur_bei_einfacher_fahrlaessigkeit`, `auskunft_zwei_wochen`

namespace AustrianLawLean.LFG.Strafen

open AustrianLawLean.AVG.Fristen

/-! ## § 169 Abs 1: Strafrahmen -/

/-- Die Gruppen von Tatbeständen mit verschiedenem Strafrahmen nach § 169 Abs 1. -/
inductive Tatbestand where
  /-- Jede andere Zuwiderhandlung (auch gegen Drohnenvorschriften): Geldstrafe bis 22 000 Euro. -/
  | allgemein
  /-- Gewerbsmäßige Beförderung von Personen ohne die nach § 102 LFG erforderlichen Bewilligungen: mindestens 3 630 Euro. -/
  | gewerbsmaessigeBefoerderungOhneBewilligung
  /-- Verwaltungsübertretung gemäß Z 3 lit. s und t (Fluggastrechte, Rechte von Reisenden mit eingeschränkter Mobilität): mindestens 1 000 Euro. -/
  | fluggastrechte
  deriving DecidableEq, Repr

/-- Ein Strafrahmen: Geldstrafe von `mindestCent` bis `hoechstCent`; eine Freiheitsstrafe bis zu so vielen Wochen neben der Geldstrafe, wenn sie zulässig ist. -/
structure Strafrahmen where
  /-- Mindestgeldstrafe in Cent (null: keine Mindeststrafe). -/
  mindestCent : Nat
  /-- Höchste Geldstrafe in Cent. -/
  hoechstCent : Nat
  /-- Höchste Freiheitsstrafe in Wochen, `none`: keine Freiheitsstrafe zulässig. -/
  freiheitsstrafeBisWochen : Option Nat
  deriving DecidableEq, Repr

/-- § 169 Abs 1 LFG: 22 000 Euro in Cent. -/
def hoechstGeldstrafeCent : Nat := 2200000

/-- § 169 Abs 1 LFG: der Strafrahmen. Höchstens 22 000 Euro Geldstrafe; bei erschwerenden Umständen daneben auch Freiheitsstrafe bis zu sechs Wochen; Mindestgeldstrafe
    3 630 Euro bei gewerbsmäßiger Beförderung ohne Bewilligung, 1 000 Euro bei Z 3 lit. s und t. -/
def strafrahmen (t : Tatbestand) (erschwerend : Bool) : Strafrahmen where
  mindestCent :=
    match t with
    | .allgemein => 0
    | .gewerbsmaessigeBefoerderungOhneBewilligung => 363000
    | .fluggastrechte => 100000
  hoechstCent := hoechstGeldstrafeCent
  freiheitsstrafeBisWochen := if erschwerend then some 6 else none

/-- Rechtsfolge der Verwaltungsübertretung nach § 169 Abs 1 und 2. -/
inductive Folge where
  /-- Ein gerichtlich strafbarer Tatbestand liegt vor: § 169 Abs 1 gibt keinen Rahmen („wenn nicht ein gerichtlich strafbarer Tatbestand vorliegt“). -/
  | gerichtlichStrafbar
  /-- Angehöriger des Bundesheeres in Ausübung des Dienstes: Abs 1 findet keine Anwendung (Abs 2). -/
  | bundesheerImDienst
  /-- Die Verwaltungsübertretung ist mit diesem Rahmen zu bestrafen. -/
  | rahmen (r : Strafrahmen)
  deriving DecidableEq, Repr

/-- § 169 Abs 1 und 2 LFG: Folge einer Zuwiderhandlung. Das Bundesheer im Dienst steht vor dem gerichtlichen Tatbestand, weil Abs 2 Abs 1 insgesamt ausschließt (Lesart
    der Reihenfolge; die Fälle überschneiden sich nur, wenn ein Soldat im Dienst einen gerichtlich strafbaren Tatbestand erfüllt). -/
def folge (gerichtlichStrafbar bundesheerImDienst : Bool) (t : Tatbestand) (erschwerend : Bool) : Folge :=
  if bundesheerImDienst then .bundesheerImDienst
  else if gerichtlichStrafbar then .gerichtlichStrafbar
  else .rahmen (strafrahmen t erschwerend)

/-- Liegt eine bestimmte Strafe im Rahmen? Geldstrafe in Cent; Freiheitsstrafe in Wochen (`none`: keine). -/
def imRahmen (r : Strafrahmen) (geldCent : Nat) (freiheitWochen : Option Nat) : Bool :=
  decide (r.mindestCent ≤ geldCent) && decide (geldCent ≤ r.hoechstCent) &&
  match freiheitWochen, r.freiheitsstrafeBisWochen with
  | none, _ => true
  | some _, none => false
  | some w, some m => decide (w ≤ m)

/-- Befund: Die Obergrenze der Geldstrafe ist in jedem Tatbestand 22 000 Euro, mit oder ohne erschwerende Umstände. -/
theorem hoechstbetrag_immer_22000 (t : Tatbestand) (e : Bool) : (strafrahmen t e).hoechstCent = 2200000 := by
  rfl

/-- Befund: Erschwerende Umstände ändern den Rahmen der Geldstrafe nicht, sie lassen nur zusätzlich eine Freiheitsstrafe zu. -/
theorem erschwerung_aendert_geldrahmen_nicht (t : Tatbestand) :
    (strafrahmen t true).mindestCent = (strafrahmen t false).mindestCent ∧
    (strafrahmen t true).hoechstCent = (strafrahmen t false).hoechstCent := by
  simp [strafrahmen]

/-- Befund: Eine Freiheitsstrafe ist nur bei erschwerenden Umständen zulässig. -/
theorem freiheitsstrafe_nur_bei_erschwerung (t : Tatbestand) (e : Bool) :
    (strafrahmen t e).freiheitsstrafeBisWochen ≠ none ↔ e = true := by
  cases e <;> simp [strafrahmen]

/-- Befund: In jedem Rahmen liegt der Mindestbetrag nicht über dem Höchstbetrag; der Rahmen lässt sich ausfüllen. -/
theorem mindest_nie_ueber_hoechst (t : Tatbestand) (e : Bool) :
    (strafrahmen t e).mindestCent ≤ (strafrahmen t e).hoechstCent := by
  cases t <;> simp [strafrahmen, hoechstGeldstrafeCent]

/-- Befund: Liegt ein gerichtlich strafbarer Tatbestand vor (und ist es kein Soldat im Dienst), gibt § 169 Abs 1 keinen Rahmen; bei einem Soldaten im Dienst auch dann nicht. Beides ist
    ein eigenes Ergebnis, nicht eine Strafe von null. -/
theorem gericht_geht_vor (t : Tatbestand) (e : Bool) :
    folge true false t e = .gerichtlichStrafbar ∧ folge false true t e = .bundesheerImDienst ∧
    folge true true t e = .bundesheerImDienst := by
  simp [folge]

/-- Beispiele: Eine Strafe von 25 000 Euro (2 500 000 Cent) liegt über jedem Rahmen; 22 000 Euro genau im Rahmen. Bei der Beförderung ohne Bewilligung sind 3 000 Euro
    zu wenig und 3 630 Euro genug. Freiheitsstrafe: nur mit erschwerenden Umständen, bis sechs Wochen. -/
theorem rahmen_beispiele :
    imRahmen (strafrahmen .allgemein false) 2500000 none = false ∧
    imRahmen (strafrahmen .allgemein false) 2200000 none = true ∧
    imRahmen (strafrahmen .allgemein false) 0 none = true ∧
    imRahmen (strafrahmen .gewerbsmaessigeBefoerderungOhneBewilligung false) 300000 none = false ∧
    imRahmen (strafrahmen .gewerbsmaessigeBefoerderungOhneBewilligung false) 363000 none = true ∧
    imRahmen (strafrahmen .fluggastrechte false) 99999 none = false ∧
    imRahmen (strafrahmen .fluggastrechte false) 100000 none = true ∧
    imRahmen (strafrahmen .allgemein false) 50000 (some 2) = false ∧
    imRahmen (strafrahmen .allgemein true) 50000 (some 6) = true ∧
    imRahmen (strafrahmen .allgemein true) 50000 (some 7) = false := by
  decide

/-! ## § 169 Abs 1 Satz 5: Verfall -/

/-- Ergebnis zum Verfall einer Drohne. -/
inductive Nebenfolge where
  /-- Die Drohne kann für verfallen erklärt werden (Ermessen der Behörde; „können“). -/
  | verfallKannErklaertWerden
  /-- Die Voraussetzungen des § 17 Abs 1 VStG fehlen: kein Verfall. -/
  | keinVerfall
  deriving DecidableEq, Repr

/-- § 169 Abs 1 Satz 5 LFG mit § 17 Abs 1 VStG: Die Drohne kann nur für verfallen erklärt werden, wenn sie im Eigentum des Täters oder eines Mitschuldigen steht oder ihnen
    vom Verfügungsberechtigten überlassen wurde, obwohl dieser die Verwendung für eine mit Verfall bedrohte Übertretung hätte erkennen müssen. -/
def verfall (drohneGegenstandDerUebertretung eigentumTaeterOderMitschuldiger ueberlassenObwohlErkennbar : Bool) : Nebenfolge :=
  if drohneGegenstandDerUebertretung && (eigentumTaeterOderMitschuldiger || ueberlassenObwohlErkennbar)
  then .verfallKannErklaertWerden else .keinVerfall

/-- Befund: Ohne Eigentum und ohne erkennbare Überlassung kein Verfall, auch wenn die Drohne der Gegenstand der Übertretung ist. -/
theorem verfall_nur_bei_eigentum_oder_ueberlassung :
    verfall true false false = .keinVerfall ∧ verfall true true false = .verfallKannErklaertWerden ∧
    verfall true false true = .verfallKannErklaertWerden ∧ verfall false true true = .keinVerfall := by
  decide

/-! ## § 169 Abs 3 und 4: Ausland, Selbstanzeige -/

/-- § 169 Abs 3 LFG: Eine Verwaltungsübertretung im Ausland ist strafbar, wenn sie bei der Verwendung eines Luftfahrzeugs österreichischer Staatszugehörigkeit oder eines von einem
    österreichischen Luftverkehrsunternehmen eingesetzten Luftfahrzeugs begangen wurde und nicht schon eine ausländische Behörde die Strafverfolgung eingeleitet hat. -/
def strafbarImAusland (oesterreichischesLuftfahrzeugOderUnternehmen auslaendischeVerfolgungEingeleitet : Bool) : Bool :=
  oesterreichischesLuftfahrzeugOderUnternehmen && !auslaendischeVerfolgungEingeleitet

/-- Ergebnis zu § 169 Abs 4. -/
inductive Einleitung where
  /-- Das Verfahren ist nicht einzuleiten (Abs 4). -/
  | nichtEinzuleiten
  /-- Abs 4 schließt die Einleitung nicht aus. -/
  | nichtDurchAbs4Ausgeschlossen
  deriving DecidableEq, Repr

/-- § 169 Abs 4 LFG: Kein Verfahren, wenn kein Verdacht auf Vorsatz oder grobe Fahrlässigkeit besteht **und** der Verdacht ausschließlich auf einer eigenen Meldung eines
    Ereignisses nach § 136 beruht. -/
def einleitung (verdachtVorsatzOderGrobFahrlaessig verdachtNurAusEigenerMeldung : Bool) : Einleitung :=
  if !verdachtVorsatzOderGrobFahrlaessig && verdachtNurAusEigenerMeldung then .nichtEinzuleiten else .nichtDurchAbs4Ausgeschlossen

/-- Befund: Wer ein Ereignis meldet, wird bei bloßer Fahrlässigkeit (kein Verdacht auf Vorsatz oder grobe Fahrlässigkeit) nicht verfolgt, sofern der Verdacht nur aus der Meldung
    stammt; bei grober Fahrlässigkeit oder anderen Erkenntnisquellen schon. -/
theorem meldung_schuetzt_nur_bei_einfacher_fahrlaessigkeit :
    einleitung false true = .nichtEinzuleiten ∧ einleitung true true = .nichtDurchAbs4Ausgeschlossen ∧
    einleitung false false = .nichtDurchAbs4Ausgeschlossen := by
  decide

/-- Beispiele zu Abs 3: Österreichisches Luftfahrzeug im Ausland ohne ausländische Verfolgung strafbar, mit ausländischer Verfolgung nicht; ausländisches Luftfahrzeug nicht. -/
theorem ausland_beispiele :
    strafbarImAusland true false = true ∧ strafbarImAusland true true = false ∧ strafbarImAusland false false = false := by
  decide

/-! ## § 169 Abs 5: Auskunft über den Piloten -/

/-- Wann ist die Auskunft nach § 169 Abs 5 zu erteilen? -/
inductive Auskunftsfrist where
  /-- Unverzüglich (keine schriftliche Aufforderung). -/
  | unverzueglich
  /-- Bis zum Ende dieses Tages (schriftliche Aufforderung, zwei Wochen nach Zustellung). -/
  | bis (ende : Tag)
  deriving DecidableEq, Repr

/-- § 169 Abs 5 Satz 4 LFG: Die Auskunft ist unverzüglich, bei schriftlicher Aufforderung binnen zwei Wochen nach Zustellung zu erteilen (Frist nach § 32 AVG, Lesart,
    Feiertage jedes Jahres). -/
def auskunftsfrist (schriftlich : Bool) (zustellung : Tag) : Auskunftsfrist :=
  if schriftlich then .bis (AustrianLawLean.Grundlagen.Fristende.werktagAvg (zustellung + 7 * 2)) else .unverzueglich

/-- Befund: Die schriftliche Aufforderung gibt mindestens vierzehn Tage; die Frist ist nie kürzer als zwei Wochen. -/
theorem auskunft_zwei_wochen (z : Tag) :
    ∃ e, auskunftsfrist true z = .bis e ∧ z + 14 ≤ e := by
  refine ⟨AustrianLawLean.Grundlagen.Fristende.werktagAvg (z + 7 * 2), by simp [auskunftsfrist], ?_⟩
  exact AustrianLawLean.Grundlagen.Fristende.werktagAvg_nie_frueher (z + 7 * 2)

/-- Beispiele: Zustellung am Donnerstag 3. Dezember 2026: Ende Donnerstag 17. Dezember 2026. Zustellung am Mittwoch 9. Dezember 2026: Ende Mittwoch 23.
    Dezember 2026. Zustellung am Donnerstag 10. Dezember 2026: das rechnerische Ende, Donnerstag 24. Dezember 2026, ist nach § 33 Abs 2 AVG kein Fristende (der 24. Dezember zählt als freier Tag), dasselbe gilt für
    den 25. und 26. Dezember und den Sonntag 27.; Fristende ist Montag 28. Dezember 2026. Ohne schriftliche Aufforderung: unverzüglich. -/
theorem auskunft_beispiele :
    auskunftsfrist true (tagNr 2026 12 3) = .bis (tagNr 2026 12 17) ∧
    auskunftsfrist true (tagNr 2026 12 9) = .bis (tagNr 2026 12 23) ∧
    auskunftsfrist true (tagNr 2026 12 10) = .bis (tagNr 2026 12 28) ∧
    auskunftsfrist false (tagNr 2026 12 9) = .unverzueglich := by
  decide

/-- Auch nach 2027 zählen die Feiertage: Zustellung am 17. April 2028, zwei Wochen; der 1. Mai ist ein Feiertag. -/
example : auskunftsfrist true (tagNr 2028 4 17) = .bis (tagNr 2028 5 2) := by decide

/-- Der 24. Dezember ist nach § 33 Abs 2 AVG frei: Zustellung am 10. Dezember 2029, zwei Wochen, Ende am 27. Dezember. -/
example : auskunftsfrist true (tagNr 2029 12 10) = .bis (tagNr 2029 12 27) := by decide

end AustrianLawLean.LFG.Strafen
