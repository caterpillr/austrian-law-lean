import AustrianLawLean.Grundlagen.Datum

/-!
# Glücksspiel, Ausspielung und Monopol (§§ 1 bis 4 GSpG)

Fassung: RIS, geltende Fassung am 30. Dezember 2026 (nach BGBl. I Nr. 128/2026; §§ 2 Abs 3 Satz 1
und weitere Teile ändern sich erst mit 1. Oktober 2027). GSpG § 1 (`NOR40161340`), § 2 (`NOR40282719`), § 3
(`NOR12050525`), § 4 (`NOR40282720`).

Zitate:
* **§ 1 Abs 1 GSpG:** „Ein Glücksspiel im Sinne dieses Bundesgesetzes ist ein Spiel, bei dem die
  Entscheidung über das Spielergebnis ausschließlich oder vorwiegend vom Zufall abhängt.“
* **§ 1 Abs 2 GSpG:** „Glücksspiele im Sinne dieses Bundesgesetzes sind insbesondere die Spiele
  Roulette, Beobachtungsroulette, Poker, Black Jack, Two Aces, Bingo, Keno, Baccarat und Baccarat
  chemin de fer und deren Spielvarianten.“
* **§ 2 Abs 1 GSpG:** „Ausspielungen sind Glücksspiele, 1. die ein Unternehmer veranstaltet,
  organisiert, anbietet oder zugänglich macht und 2. bei denen Spieler oder andere eine
  vermögenswerte Leistung in Zusammenhang mit der Teilnahme am Glücksspiel erbringen (Einsatz) und 3.
  bei denen vom Unternehmer, von Spielern oder von anderen eine vermögenswerte Leistung in Aussicht
  gestellt wird (Gewinn).“
* **§ 2 Abs 2 GSpG:** „Unternehmer ist, wer selbstständig eine nachhaltige Tätigkeit zur Erzielung von
  Einnahmen aus der Durchführung von Glücksspielen ausübt, mag sie auch nicht auf Gewinn gerichtet
  sein. Wenn von unterschiedlichen Personen in Absprache miteinander Teilleistungen zur Durchführung
  von Glücksspielen mit vermögenswerten Leistungen im Sinne der Z 2 und 3 des Abs. 1 an einem Ort
  angeboten werden, so liegt auch dann Unternehmereigenschaft aller an der Durchführung des
  Glücksspiels unmittelbar beteiligten Personen vor, wenn bei einzelnen von ihnen die
  Einnahmenerzielungsabsicht fehlt oder sie an der Veranstaltung, Organisation oder dem Angebot des
  Glücksspiels nur beteiligt sind.“
* **§ 2 Abs 4 GSpG:** „Verbotene Ausspielungen sind Ausspielungen, für die eine Konzession oder
  Bewilligung nach diesem Bundesgesetz nicht erteilt wurde und die nicht vom Glücksspielmonopol des
  Bundes gemäß § 4 ausgenommen sind.“
* **§ 3 GSpG:** „Das Recht zur Durchführung von Glücksspielen ist, soweit in diesem Bundesgesetz nicht
  anderes bestimmt wird, dem Bund vorbehalten (Glücksspielmonopol).“
* **§ 4 Abs 1 GSpG:** „Glücksspiele unterliegen nicht dem Glücksspielmonopol des Bundes, wenn sie 1.
  nicht in Form einer Ausspielung im Sinne des § 2 Abs. 1 und 2. a) bloß zum Zeitvertreib und um
  geringe Beträge oder b) nur einmalig zur Veräußerung eines körperlichen Vermögensgegenstandes
  durchgeführt werden.“
* **§ 4 Abs 2 GSpG:** „Landesausspielungen mit Glücksspielautomaten nach Maßgabe des § 5 unterliegen
  nicht dem Glücksspielmonopol des Bundes.“
* **§ 4 Abs 3 GSpG:** „Warenausspielungen mit Glücksspielautomaten unterliegen nicht dem
  Glücksspielmonopol des Bundes, wenn die vermögenswerte Leistung nach § 2 Abs. 1 Z 2 den Betrag oder
  den Gegenwert von 1 Euro nicht übersteigt und es sich um die Schaustellergeschäfte des
  „Fadenziehens“, „Stoppelziehens“, „Glücksrades“, „Blinkers“, […] sowie um diesen ähnliche Spiele
  handelt. Eine Warenausspielung liegt nicht vor, wenn die Einlösung des Gewinns in Geld möglich ist.“
* **§ 4 Abs 5 GSpG:** „Glückshäfen, Juxausspielungen und Tombolaspiele unterliegen nicht dem
  Glücksspielmonopol, solange das zusammengerechnete Spielkapital solcher Ausspielungen desselben
  Veranstalters 10 000 Euro im Kalenderjahr nicht übersteigt und wenn mit der Ausspielung nicht
  persönliche Interessen der Veranstalter oder Erwerbszwecke verfolgt werden.“ Bis 28. Dezember 2026
  stand hier „4 000 Euro“ (§ 60 Abs 53: in Kraft mit Ablauf des Tages der Kundmachung).
* **§ 4 Abs 6 GSpG** (Auszug): „Ausspielungen mit Kartenspielen in Turnierform zum bloßen Zeitvertreib
  unterliegen nicht dem Glücksspielmonopol des Bundes, wenn 1. die Einsätze (alle vermögenswerten
  Leistungen) pro Teilnehmer und Turnier insgesamt höchstens 10 Euro betragen und 2. nicht mehr als
  100 Spieler teilnehmen und 3. die Summe der in Aussicht gestellten vermögenswerten Leistungen
  (Gewinne in Geld, Waren oder geldwerten Leistungen) die Summe aller vermögenswerten Leistungen nach
  Z 1 nicht übersteigt und 4. die Ausspielung im Rahmen einer aufrechten Gastgewerbeberechtigung nach
  § 111 Abs. 1 Gewerbeordnung 1994 in den Betriebsräumen des Berechtigten stattfindet und sie
  höchstens einmal im Quartal pro Gastgewerbeberechtigung erfolgt. Ausspielungen nach diesem Absatz
  dürfen nur an ortsfesten Veranstaltungsorten und nicht über elektronische Medien durchgeführt
  werden, wobei an ein und demselben Veranstaltungsort monatlich insgesamt höchstens eine Ausspielung
  mit Kartenspielen in Turnierform zum bloßen Zeitvertreib durchgeführt werden darf.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "GSpG §1"`, `"GSpG §2"` (Vwgh, Vfgh, Justiz), 5. Dezember 2026.
* **VwGH Ro 2025/12/0027 (ECLI:AT:VWGH:2026:RO2025120027.J01 und .J02):** »Die Frage, ob bei Spielen
  das Spielergebnis vorwiegend vom Zufall oder der Geschicklichkeit abhängt, unterliegt der
  Beurteilung im Einzelfall«; haben Fähigkeiten und Zufall Einfluss, ist entscheidend, ob die
  abstrakte Steuerbarkeit kausaler Gegebenheiten rationale Gewinnerwartungen begründen kann. Das Modell
  nimmt deshalb „vorwiegend Zufall“ als Parameter (`Spiel.zufallVorwiegend`).
* **VwGH Ra 2025/12/0008 (ECLI:AT:VWGH:2026:RA2025120008.L01):** Das vierte Tatbild des § 52 Abs 1 Z 1
  GSpG beschreibt, dass sich jemand an verbotenen Ausspielungen unternehmerisch beteiligt, ohne sie
  selbst zu veranstalten. Dazu `GSpG.Strafen`.
* **OGH RS0038378:** Zivilrechtlich verbotene Spiele im Sinn des § 1174 Abs 2 ABGB sind jene mit dem
  Charakter nach § 168 StGB und § 1 Abs 1 GSpG (Anschluss ans Zivilrecht, nicht modelliert).
* **OGH RS0102178** (`ECLI:AT:OGH0002:1996:RS0102178`, Spiele im Sinn des § 1174 Abs 2 ABGB nach § 168 Abs 1
  StGB und § 1 Abs 1 GSpG; Beisätze T14 und T15 aus OGH 6 Ob 228/24h vom 18. 12. 2025, ebenso
  4 Ob 82/25z vom 28. 1. 2026 und 9 Ob 86/25z vom 19. 2. 2026, T15 auch
  8 Ob 94/25v vom 20. 2. 2026): „Ob ein Spiel ein Glücksspiel im Sinn des GSpG ist, ist eine Rechtsfrage, die nur auf Basis der konkreten Feststellungen zur tatsächlichen Funktionsweise des Spiels
  beantwortet werden kann.“ Der Kläger „hat daher auch zu beweisen, dass ein Spiel iSd § 1 Abs 1 GSpG
  vorliegt, bei dem der Spielerfolg ausschließlich oder vorwiegend vom Zufall abhängt“. Hier (Videospiel
  mit „Lootboxen“): Der menschliche Spieler kann „trotz der vom Zufall abhängigen Zuteilung einzelner
  digitaler Inhalte“ den Spielverlauf „mit einer für den Spielerfolg geeigneten Wahrscheinlichkeit
  steuern“, sodass „eine rationale Gewinnerwartung begründet wird“; der Beweis, dass bei einem
  „(glücksspielrechtlich als Gesamtheit zu betrachtenden) Spielmodus“ das Spielergebnis „ausschließlich
  oder vorwiegend vom Zufall abhängt, nicht erbracht“. Das stützt die Wahl von `zufallVorwiegend` als
  Parameter (Beurteilung nach den Feststellungen zum einzelnen Spiel, im Gesamtmodus); das Modell
  entscheidet die Frage nicht und regelt die Beweislast im Zivilprozess nicht.

## Befunde

* **Ohne Unternehmer keine Ausspielung (`ohne_unternehmer_keine_verbotene_ausspielung`):** Ein
  Glücksspiel, das kein Unternehmer im Sinn des § 2 Abs 2 anbietet (Pokerrunde unter Freunden), ist nie
  eine verbotene Ausspielung. Es kann trotzdem ein Glücksspiel sein und nach § 168 StGB zu beurteilen
  sein (`GSpG.Strafen`).
* **Konzession schlägt Verbot (`mit_konzession_nie_verboten`):** Eine Ausspielung mit Konzession oder
  Bewilligung ist nie verboten.
* **Grenzen der Ausnahmen (`turnier_grenzen`, `tombola_grenzen`, `warenausspielung_grenzen`):** Das
  Kartenturnier im Gasthaus fällt mit 10 Euro Einsatz und 100 Spielern aus dem Monopol, nicht mit 11
  Euro oder 101 Spielern; die Tombola bis 10 000 Euro Spielkapital im Kalenderjahr (bis 28. Dezember 2026: 4 000 Euro); die
  Warenausspielung
  nur bis 1 Euro Einsatz und nur, wenn der Gewinn nicht in Geld einlösbar ist.
* **Monopol ohne Ausspielung bleibt Monopol (`Einordnung.monopolOhneAusspielung`):** Ein Glücksspiel,
  das keine Ausspielung ist und nicht bloß zum Zeitvertreib um geringe Beträge läuft, ist nach § 3
  dem Bund vorbehalten, aber keine „verbotene Ausspielung“ nach § 2 Abs 4.

**Annahmen:** „Vorwiegend Zufall“, „bloß zum Zeitvertreib und um geringe Beträge“, „persönliche
Interessen oder Erwerbszwecke“ und „selbstständig, nachhaltig“ sind Wertungen und kommen als Parameter
herein. Beträge in Cent. Für die Tombolagrenze gilt die Fassung am Tag der Ausspielung (§ 60 Abs 53
enthält dafür keine Übergangsregel); das Spielkapital zählt das ganze Kalenderjahr.

## Nicht modelliert

* § 4 Abs 4 (Lebensversicherungsverträge), die Anzeige des Turniers nach § 4 Abs 6 letzter Satz (ihr
  Fehlen ist Verwaltungsübertretung nach § 52 Abs 1 Z 5, aber nach dem Wortlaut keine Bedingung der
  Ausnahme), Turnierform im Einzelnen, die Schaustellergeschäfte der Aufzählung im Einzelnen.
* Landesausspielungen (§ 5) und ihre Voraussetzungen (nur als Parameter `landesbewilligung`),
  Konzessionen (§§ 14 ff, Lotterien, Spielbanken, elektronische Lotterien), Verordnungsermächtigung
  des § 1 Abs 2 Satz 2 (nur als `benannt`), Automatenbegriff des § 2 Abs 3, Sportwetten
  (Landesrecht), Einfluss des Unionsrechts.
* § 4 Abs 6 letzter Satz: Die Anzeige geht seit 29. Dezember 2026 an die Glücksspielaufsichtsbehörde
  (Finanzamt Österreich); wie bisher nur der Wortlaut, keine Bedingung der Ausnahme.
* § 2 Abs 2 Satz 2 nur als eine Bedingung (`inAbspracheMitAnderen`, `unmittelbarBeteiligt`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 1 bis 4 GSpG, VwGH Ro 2025/12/0027, Ra 2025/12/0008 | `ohne_unternehmer_keine_verbotene_ausspielung`, `mit_konzession_nie_verboten`, `turnier_grenzen`, `tombola_grenzen`

namespace AustrianLawLean.GSpG.Begriffe

open AustrianLawLean.Grundlagen

/-- Wer das Spiel anbietet (§ 2 Abs 2). -/
structure Anbieter where
  /-- § 2 Abs 2 Satz 1: selbstständige nachhaltige Tätigkeit zur Erzielung von Einnahmen aus der
      Durchführung von Glücksspielen (auch ohne Gewinnabsicht). -/
  selbststaendigNachhaltig : Bool := false
  /-- § 2 Abs 2 Satz 2: Teilleistungen werden von verschiedenen Personen in Absprache miteinander an
      einem Ort angeboten. -/
  inAbspracheMitAnderen : Bool := false
  /-- § 2 Abs 2 Satz 2: Die Person ist an der Durchführung unmittelbar beteiligt. -/
  unmittelbarBeteiligt : Bool := false
  deriving DecidableEq, Repr

/-- § 2 Abs 2: Unternehmer ist, wer selbstständig nachhaltig Einnahmen aus Glücksspielen erzielen
    will, und (Satz 2) jeder unmittelbar Beteiligte, wenn mehrere in Absprache Teilleistungen an einem
    Ort anbieten. -/
def Anbieter.istUnternehmer (a : Anbieter) : Bool :=
  a.selbststaendigNachhaltig || (a.inAbspracheMitAnderen && a.unmittelbarBeteiligt)

/-- Die Voraussetzungen der Ausnahmen des § 4 Abs 3, 5 und 6, soweit sie nicht die Höhe des Einsatzes
    betreffen. -/
structure Ausnahmeangaben where
  /-- § 4 Abs 1 Z 2 lit a: bloß zum Zeitvertreib und um geringe Beträge (Wertung). -/
  zeitvertreibGeringeBetraege : Bool := false
  /-- § 4 Abs 1 Z 2 lit b: nur einmalig zur Veräußerung eines körperlichen Vermögensgegenstandes. -/
  einmaligVeraeusserung : Bool := false
  /-- § 4 Abs 2: Landesausspielung mit Glücksspielautomaten nach Maßgabe des § 5 (Verweis). -/
  landesbewilligung : Bool := false
  /-- § 4 Abs 3: eines der aufgezählten Schaustellergeschäfte oder ein ähnliches Spiel. -/
  schaustellerspiel : Bool := false
  /-- § 4 Abs 3 Satz 2: Der Gewinn ist in Geld einlösbar (dann keine Warenausspielung). -/
  gewinnInGeldEinloesbar : Bool := false
  /-- § 4 Abs 5: Glückshafen, Juxausspielung oder Tombola. -/
  tombolaart : Bool := false
  /-- § 4 Abs 5: zusammengerechnetes Spielkapital desselben Veranstalters im Kalenderjahr, Cent. -/
  spielkapitalImJahrCent : Nat := 0
  /-- § 4 Abs 5: persönliche Interessen der Veranstalter oder Erwerbszwecke werden verfolgt. -/
  persoenlicheOderErwerb : Bool := false
  /-- § 4 Abs 6: Kartenspiel in Turnierform zum bloßen Zeitvertreib. -/
  kartenturnier : Bool := false
  /-- § 4 Abs 6 Z 2: Zahl der Spieler. -/
  spieler : Nat := 0
  /-- § 4 Abs 6 Z 3: Summe der in Aussicht gestellten Gewinne, Cent. -/
  gewinnsummeCent : Nat := 0
  /-- § 4 Abs 6 Z 4: im Rahmen einer aufrechten Gastgewerbeberechtigung in den Betriebsräumen. -/
  imGastgewerbe : Bool := false
  /-- § 4 Abs 6 Z 4: höchstens einmal im Quartal pro Gastgewerbeberechtigung. -/
  hoechstensEinmalImQuartal : Bool := false
  /-- § 4 Abs 6 Satz 2: ortsfest und nicht über elektronische Medien. -/
  ortsfestNichtElektronisch : Bool := false
  /-- § 4 Abs 6 Satz 2: am Veranstaltungsort höchstens eine Ausspielung dieser Art im Monat. -/
  hoechstensEineImMonatAmOrt : Bool := false
  deriving DecidableEq, Repr

/-- § 4 Abs 5: Höchstes zusammengerechnetes Spielkapital im Kalenderjahr, Cent. Seit 29. Dezember 2026
    10 000 Euro (BGBl. I Nr. 128/2026, § 60 Abs 53), davor 4 000 Euro. -/
def tombolaGrenzeCent (tag : Datum) : Nat :=
  if Datum.lt tag ⟨2026, 12, 29⟩ then 400000 else 1000000

/-- Ein Spiel mit allem, was §§ 1 bis 4 verlangen. -/
structure Spiel where
  /-- Tag der Ausspielung (für die Fassung, etwa die Grenze der Tombola nach § 4 Abs 5). -/
  spielAm : Datum
  /-- § 1 Abs 1: Die Entscheidung über das Spielergebnis hängt ausschließlich oder vorwiegend vom
      Zufall ab (Wertung im Einzelfall, VwGH Ro 2025/12/0027). -/
  zufallVorwiegend : Bool
  /-- § 1 Abs 2: ein dort genanntes Spiel (Roulette, Poker, …) oder eines, das der Bundesminister
      durch Verordnung bezeichnet hat. -/
  benannt : Bool := false
  anbieter : Anbieter := {}
  /-- § 2 Abs 1 Z 2: Einsatz in Cent; 0 heißt, es wird keine vermögenswerte Leistung erbracht. -/
  einsatzCent : Nat := 0
  /-- § 2 Abs 1 Z 3: Ein Gewinn wird in Aussicht gestellt. -/
  gewinnInAussicht : Bool := false
  /-- § 2 Abs 4: Konzession oder Bewilligung nach dem GSpG wurde erteilt. -/
  konzessionOderBewilligung : Bool := false
  angaben : Ausnahmeangaben := {}
  deriving DecidableEq, Repr

/-- § 1 Abs 1 und 2: Glücksspiel ist, was vorwiegend vom Zufall abhängt, und was in Abs 2 benannt ist
    (auch wenn Geschicklichkeit mitspielt). -/
def Spiel.istGluecksspiel (s : Spiel) : Bool := s.zufallVorwiegend || s.benannt

/-- § 2 Abs 1: Ausspielung ist ein Glücksspiel mit Unternehmer (Z 1), Einsatz (Z 2) und Gewinn (Z 3). -/
def Spiel.istAusspielung (s : Spiel) : Bool :=
  s.istGluecksspiel && s.anbieter.istUnternehmer && decide (0 < s.einsatzCent) && s.gewinnInAussicht

/-- Die Ausnahmen aus dem Glücksspielmonopol nach § 4. -/
inductive Ausnahme where
  | zeitvertreibGeringeBetraege
  | einmaligVeraeusserung
  | landesausspielung
  | warenausspielung
  | tombola
  | kartenturnier
  deriving DecidableEq, Repr

/-- § 4 Abs 6: Voraussetzungen des Kartenturniers. Bei der Summe der Einsätze (Z 3) wird nach dem
    Wortlaut der Einsatz pro Teilnehmer mal Teilnehmerzahl gerechnet. -/
def Spiel.turnierErfuellt (s : Spiel) : Bool :=
  let a := s.angaben
  a.kartenturnier && decide (s.einsatzCent ≤ 1000) && decide (a.spieler ≤ 100)
    && decide (a.gewinnsummeCent ≤ s.einsatzCent * a.spieler) && a.imGastgewerbe
    && a.hoechstensEinmalImQuartal && a.ortsfestNichtElektronisch && a.hoechstensEineImMonatAmOrt

/-- § 4: Welche Ausnahme greift? Abs 1 gilt nur für Glücksspiele, die keine Ausspielung sind;
    Abs 2, 3, 5 und 6 nur für Ausspielungen. Bei mehreren Ausnahmen gilt die erste in der Reihenfolge
    des Gesetzes. -/
def Spiel.ausnahme (s : Spiel) : Option Ausnahme :=
  let a := s.angaben
  if !s.istAusspielung && a.zeitvertreibGeringeBetraege then some .zeitvertreibGeringeBetraege
  else if !s.istAusspielung && a.einmaligVeraeusserung then some .einmaligVeraeusserung
  else if s.istAusspielung && a.landesbewilligung then some .landesausspielung
  else if s.istAusspielung && a.schaustellerspiel && decide (s.einsatzCent ≤ 100)
      && !a.gewinnInGeldEinloesbar then some .warenausspielung
  else if s.istAusspielung && a.tombolaart && decide (a.spielkapitalImJahrCent ≤ tombolaGrenzeCent s.spielAm)
      && !a.persoenlicheOderErwerb then some .tombola
  else if s.istAusspielung && s.turnierErfuellt then some .kartenturnier
  else none

/-- Einordnung eines Spiels nach §§ 1 bis 4. -/
inductive Einordnung where
  /-- Kein Glücksspiel nach § 1 (Geschicklichkeitsspiel). Das Gesetz regelt es nicht. -/
  | keinGluecksspiel
  /-- Glücksspiel, aber nach § 4 vom Monopol ausgenommen. -/
  | vomMonopolAusgenommen (grund : Ausnahme)
  /-- Glücksspiel ohne Ausspielung und ohne Ausnahme: dem Bund vorbehalten (§ 3), aber keine
      Ausspielung und daher nicht „verbotene Ausspielung“ nach § 2 Abs 4. -/
  | monopolOhneAusspielung
  /-- Ausspielung mit Konzession oder Bewilligung. -/
  | erlaubteAusspielung
  /-- § 2 Abs 4: verbotene Ausspielung. -/
  | verboteneAusspielung
  deriving DecidableEq, Repr

/-- §§ 1 bis 4 zusammen. -/
def Spiel.einordnung (s : Spiel) : Einordnung :=
  if !s.istGluecksspiel then .keinGluecksspiel
  else match s.ausnahme with
    | some g => .vomMonopolAusgenommen g
    | none =>
      if !s.istAusspielung then .monopolOhneAusspielung
      else if s.konzessionOderBewilligung then .erlaubteAusspielung
      else .verboteneAusspielung

/-- Beispiel: Ein Wirt betreibt gegen Einsatz von 1 Euro einen Spielautomaten mit Gewinnchance, ohne
    Bewilligung. -/
def automatImWirtshaus : Spiel :=
  { spielAm := ⟨2026, 12, 30⟩, zufallVorwiegend := true, anbieter := { selbststaendigNachhaltig := true },
    einsatzCent := 100, gewinnInAussicht := true }

/-- Beispiel: Pokerrunde unter Freunden, Einsatz 20 Euro, niemand ist Unternehmer. -/
def pokerrunde : Spiel :=
  { spielAm := ⟨2026, 12, 30⟩, zufallVorwiegend := false, benannt := true, einsatzCent := 2000,
    gewinnInAussicht := true }

/-- Beispiel: Gasthauskartenturnier, 10 Euro Einsatz, 40 Spieler, Gewinne 400 Euro. -/
def kartenturnier : Spiel :=
  { spielAm := ⟨2026, 12, 30⟩, zufallVorwiegend := false, benannt := true,
    anbieter := { selbststaendigNachhaltig := true }, einsatzCent := 1000, gewinnInAussicht := true,
    angaben := { kartenturnier := true, spieler := 40, gewinnsummeCent := 40000, imGastgewerbe := true,
                 hoechstensEinmalImQuartal := true, ortsfestNichtElektronisch := true,
                 hoechstensEineImMonatAmOrt := true } }

/-- Beispiel: Geschicklichkeitsspiel ohne Zufallsanteil. -/
def geschicklichkeit : Spiel := { spielAm := ⟨2026, 12, 30⟩, zufallVorwiegend := false }

/-- Beispiel: Glücksspiel ohne Einsatz, das keine Ausspielung ist und nicht bloß zum Zeitvertreib läuft. -/
def spielOhneEinsatz : Spiel := { spielAm := ⟨2026, 12, 30⟩, zufallVorwiegend := true }

/-- Jeder Ausgang von `einordnung` kommt vor (Nicht-Leerheit). -/
theorem einordnung_beispiele :
    automatImWirtshaus.einordnung = .verboteneAusspielung ∧
    ({ automatImWirtshaus with konzessionOderBewilligung := true } : Spiel).einordnung
      = .erlaubteAusspielung ∧
    kartenturnier.einordnung = .vomMonopolAusgenommen .kartenturnier ∧
    geschicklichkeit.einordnung = .keinGluecksspiel ∧
    spielOhneEinsatz.einordnung = .monopolOhneAusspielung ∧
    pokerrunde.einordnung = .monopolOhneAusspielung := by
  decide

/-- Befund: Wer kein Unternehmer ist, veranstaltet nie eine verbotene Ausspielung. -/
theorem ohne_unternehmer_keine_verbotene_ausspielung (s : Spiel)
    (h : s.anbieter.istUnternehmer = false) : s.einordnung ≠ .verboteneAusspielung := by
  have hA : s.istAusspielung = false := by simp [Spiel.istAusspielung, h]
  unfold Spiel.einordnung
  cases hg : s.istGluecksspiel <;> cases hx : s.ausnahme <;> simp [hA]

/-- Befund: Mit Konzession oder Bewilligung ist eine Ausspielung nie verboten. -/
theorem mit_konzession_nie_verboten (s : Spiel) (h : s.konzessionOderBewilligung = true) :
    s.einordnung ≠ .verboteneAusspielung := by
  unfold Spiel.einordnung
  cases hg : s.istGluecksspiel <;> cases hx : s.ausnahme <;> cases ha : s.istAusspielung <;>
    simp [h]

/-- Befund: Wer nicht Unternehmer ist, kann sich nur auf § 4 Abs 1 berufen; die Ausnahmen für
    Ausspielungen sind ihm (mangels Ausspielung) nie nötig. Zeigt, dass die Pokerrunde unter Freunden
    mit 20 Euro Einsatz als Glücksspiel gilt, aber nicht verboten ist (Nicht-Leerheit des Satzes). -/
theorem pokerrunde_nicht_verboten : pokerrunde.anbieter.istUnternehmer = false ∧
    pokerrunde.einordnung ≠ .verboteneAusspielung :=
  ⟨by decide, ohne_unternehmer_keine_verbotene_ausspielung _ (by decide)⟩

/-- Das Gasthausturnier mit anderem Einsatz, anderer Spielerzahl und anderer Gewinnsumme. -/
def turnierMit (einsatzCent spieler gewinnsummeCent : Nat) : Spiel :=
  { kartenturnier with
    einsatzCent := einsatzCent,
    angaben := { kartenturnier.angaben with spieler := spieler, gewinnsummeCent := gewinnsummeCent } }

/-- Die Grenzen des Kartenturniers nach § 4 Abs 6: 10 Euro und 100 Spieler sind noch erlaubt, 11 Euro
    und 101 Spieler nicht (Gewinnsumme jeweils höchstens die Summe der Einsätze). -/
theorem turnier_grenzen :
    (turnierMit 1000 100 100000).turnierErfuellt = true ∧
    (turnierMit 1100 40 40000).turnierErfuellt = false ∧
    (turnierMit 1000 101 40000).turnierErfuellt = false ∧
    (turnierMit 1000 40 40001).turnierErfuellt = false := by
  decide

/-- Die Grenze der Tombola nach § 4 Abs 5: seit 29. Dezember 2026 sind 10 000 Euro Spielkapital im
    Kalenderjahr noch ausgenommen (bis 28. Dezember 2026: 4 000 Euro), 1 Euro mehr nicht; Erwerbszwecke
    schließen die Ausnahme aus. -/
theorem tombola_grenzen :
    let t : Spiel := { spielAm := ⟨2026, 12, 29⟩, zufallVorwiegend := true,
                       anbieter := { selbststaendigNachhaltig := true }, einsatzCent := 200,
                       gewinnInAussicht := true,
                       angaben := { tombolaart := true, spielkapitalImJahrCent := 1000000 } }
    t.ausnahme = some .tombola ∧
    { t with angaben := { (t.angaben) with spielkapitalImJahrCent := 1000100 } }.ausnahme = none ∧
    { t with spielAm := ⟨2026, 12, 28⟩ }.ausnahme = none ∧
    { t with spielAm := ⟨2026, 12, 28⟩,
             angaben := { (t.angaben) with spielkapitalImJahrCent := 400000 } }.ausnahme = some .tombola ∧
    { t with spielAm := ⟨2026, 12, 28⟩,
             angaben := { (t.angaben) with spielkapitalImJahrCent := 400100 } }.ausnahme = none ∧
    { t with angaben := { (t.angaben) with persoenlicheOderErwerb := true } }.ausnahme = none := by
  decide

/-- Die Warenausspielung nach § 4 Abs 3: höchstens 1 Euro Einsatz und Gewinn nicht in Geld einlösbar. -/
theorem warenausspielung_grenzen :
    let w : Spiel := { spielAm := ⟨2026, 12, 30⟩, zufallVorwiegend := true, anbieter := { selbststaendigNachhaltig := true },
                       einsatzCent := 100, gewinnInAussicht := true,
                       angaben := { schaustellerspiel := true } }
    w.ausnahme = some .warenausspielung ∧
    { w with einsatzCent := 101 }.ausnahme = none ∧
    { w with angaben := { (w.angaben) with gewinnInGeldEinloesbar := true } }.ausnahme = none := by
  decide

/-- § 4 Abs 5: die beiden Grenzen auf den Cent und der Stichtag. -/
theorem tombolaGrenze_stichtag :
    tombolaGrenzeCent ⟨2026, 12, 28⟩ = 400000 ∧ tombolaGrenzeCent ⟨2026, 12, 29⟩ = 1000000 := by
  decide

end AustrianLawLean.GSpG.Begriffe
