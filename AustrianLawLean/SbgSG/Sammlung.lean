import AustrianLawLean.Grundlagen.Sammlungsrecht
import AustrianLawLean.Grundlagen.Wertung

/-!
# Salzburger Sammlungsgesetz 1969: Bewilligung, Anzeige, Zuständigkeit, Sperren, Verbote und Strafen (§§ 1 bis 8, 10 SbgSG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Salzburg, Fassung vom 22. Dezember 2026 (abgefragt über die Programmierschnittstelle), CC BY 4.0.
Salzburger Sammlungsgesetz 1969, LGBl. Nr. 107/1969, zuletzt geändert durch LGBl. Nr. 46/2001 (Gesetzesnummer `10000178`).
Die Bestimmungen stehen im RIS in Fassungen je Paragraph; die Fassung nach der Wiederverlautbarung 1969 gilt mit den Änderungen
LGBl. Nr. 13/1979, 16/1999 und 46/2001 (§ 11). Dokumentnummern: § 1 (`LSB12002052`), § 2 (`LSB12002053`), § 3 (`LSB12014003`),
§ 4 (`LSB12002055`), § 5 (`LSB12002056`), § 6 (`LSB12002057`), § 7 (`LSB12002058`), § 8 (`LSB12002059`), § 10 (`LSB40002350`, Fassung LGBl. Nr. 46/2001).

Zitate (wörtlich, mit […] gekürzt):
* **§ 1** (`LSB12002052`): „Öffentliche Sammlungen sind nur zu wohltätigen, gemeinnützigen oder kulturellen Zwecken und nur dann
  statthaft, wenn die Erfüllung dieser Zwecke auf öffentliche Sammlungen angewiesen ist.“
* **§ 3 Abs 2** (`LSB12014003`): „Sammlungen der im Abs. 1 Z. 3 und 5 angeführten Art, die nicht auf einen bestimmten Personenkreis
  beschränkt sind, sind zwei Wochen vor ihrem Beginn anzuzeigen […]“
* **§ 4 Abs 1** (`LSB12002055`): „Die Veranstaltung einer öffentlichen Sammlung bedarf einer behördlichen Bewilligung
  (Bewilligungsbescheid). Sie wird nach freiem Ermessen der Behörde erteilt und ist nicht übertragbar; ein Anspruch auf die
  Erteilung der Bewilligung besteht nicht.“
* **§ 4 Abs 2** (`LSB12002055`): „[…] im Gesuch ist das im § 1 bezeichnete Erfordernis glaubhaft zu machen.“
* **§ 4 Abs 3** (`LSB12002055`): Zuständig sind a) der Bürgermeister, wenn der Zweck eine Angelegenheit betrifft, bezüglich der sich
  das Interesse nur auf die in der Gemeinde verkörperte örtliche Gemeinschaft beschränkt und wenn der Bereich der Sammlung nicht über
  das Gebiet der Gemeinde hinausreicht, b) die Bezirksverwaltungsbehörde, wenn der Bereich nicht über einen politischen Bezirk
  hinausreicht, ohne dass der Tatbestand der lit. a gegeben ist, c) die Landesregierung, wenn sich der Bereich über einen
  politischen Bezirk hinaus erstreckt.
* **§ 5** (`LSB12002056`): „Einer behördlichen Bewilligung bedürfen Sammlungen nicht, wenn sie in Versammlungen, die auf
  namentlich geladene Gäste beschränkt sind, unter diesen vorgenommen werden.“
* **§ 6 Abs 3** (`LSB12002057`): „Das Sammeln unter Berufung auf eine Befürwortung amtlicher Empfehlungen ist unzulässig.“
* **§ 7 Abs 1** (`LSB12002058`): „Während der Dauer einer von der Bundes- oder der Landesregierung oder einer
  Bezirksverwaltungsbehörde angeordneten Sammlung dürfen in dem für die Sammlung bestimmten Sammelgebiet keine öffentlichen
  Sammlungen bewilligt oder abgehalten werden.“ Abs 3: Die Landesregierung kann auch für andere öffentliche Veranstaltungen die
  Bewilligung oder Abhaltung ausschließen.
* **§ 7 Abs 2** (`LSB12002058`): „Während der Dauer der Salzburger Festspiele dürfen in der Stadt Salzburg keine öffentlichen
  Sammlungen bewilligt oder abgehalten werden.“ § 7 Abs 4 (ebenda): Ausnahme durch die Landesregierung über Ansuchen; „Der Bescheid
  ersetzt eine Bewilligung gemäß § 4.“
* **§ 8 Abs 3** (`LSB12002059`): „Das Aufsuchen von Schulen, Ämtern und Behörden, ihrer Anstalten und von Betriebs- und
  Arbeitsstätten zur Vornahme von Sammlungen ist unzulässig.“
* **§ 10 Abs 1** (`LSB40002350`): „[…] sind, sofern die Handlung nicht nach § 3b des Salzburger Landes-Polizeistrafgesetzes, LGBl.
  Nr. 58/1975, strafbar ist, von der Bezirksverwaltungsbehörde mit einer Geldstrafe bis zu 220 € oder mit einer Arreststrafe bis zu
  vier Wochen zu bestrafen.“ § 10 Abs 2: „Der gleichen Strafe unterliegt der Versuch einer Übertretung.“

* **§ 6 Abs 3** (`LSB12002057`): „Das Sammeln unter Berufung auf eine Befürwortung amtlicher Empfehlungen ist unzulässig.“
* **§ 7 Abs 1** (`LSB12002058`): „Während der Dauer einer von der Bundes- oder der Landesregierung oder einer
  Bezirksverwaltungsbehörde angeordneten Sammlung dürfen in dem für die Sammlung bestimmten Sammelgebiet keine öffentlichen
  Sammlungen bewilligt oder abgehalten werden.“
* **§ 11** (`LSB40002351`): „§ 3 Abs 1 in der Fassung des Gesetzes LGBl Nr 16/1999 tritt mit 27. Februar 1999 in Kraft. (3) § 10 Abs 1
  in der Fassung des Gesetzes LGBl Nr 46/2001 tritt mit 1. Jänner 2002 in Kraft.“

## Stichtag

Jede Funktion bekommt den Tag des Sachverhalts (bei Anzeige den Tag der Anzeige) und antwortet vor dem Geltungsbeginn der gebrauchten
Fassungen nicht (`none`): Verbot und Anzeige (mit § 3) seit 27. 2. 1999, Erteilung und Zuständigkeit (§§ 1, 4, 7) seit 20. 12. 1969,
Strafe (§ 10) seit 1. 1. 2002 (`SbgSG.Sammlung.geltungsbeginn`, RIS-Metadaten).
Die Anzeigefrist wird erst für Sammlungen mit Beginn ab 2001 gerechnet (`abGeltungFrist`).

## Rechtsprechung

Suche im RIS am 23. Dezember 2026: Suchwort ‚Sammlungsgesetz‘ in den Entscheidungstexten (Justiz, VfGH, VwGH, Landesverwaltungsgerichte) und
Norm ‚SammlungsG‘ (VfGH, VwGH, Landesverwaltungsgerichte; auch mit dem Zusatz jedes Landes). Zu diesem Gesetz ist keine Entscheidung verzeichnet. Weitere Treffer betreffen das niederösterreichische
und das oberösterreichische Gesetz, darunter VwGH 28. 11. 1967, 1411/66 (Kompetenz beim Aufruf zum Warenkauf); VfGH 4. 10. 1967, G 5, 6/67,
ist mit diesen Abfragen kein Treffer und wird nur im Rechtssatz zu 1411/66 zitiert.

## Befunde

* `sbg_anzeige_grenze_vierzehn`: § 3 Abs 2 verlangt die Anzeige zwei Wochen vor Beginn. Gezählt werden vierzehn Tage (Lesart),
  zurückberechnet: fällt der 14. Tag vor Beginn auf einen Samstag, Sonntag, Feiertag, Karfreitag oder 24. Dezember, ist
  zwischen ihm und dem letzten nicht freien Tag davor offen; bis zu diesem Tag ist die Anzeige sicher rechtzeitig, nach dem
  14. Tag nicht mehr (`Fristfunktion.rueckwaertsBehoerde`, § 33 Abs 2 AVG spiegelbildlich als Lesart, Issue #1312).
* `sbg_bewilligung_ohne_glaubhaftmachung_versagen`: Ist das Erfordernis des § 1 nicht glaubhaft gemacht (§ 4 Abs 2), ist zu
  versagen. Lesart: der Text ordnet keine Versagung an, erlaubt die Sammlung aber nur bei diesem Erfordernis (§ 1).
* `sbg_sperre_versagt_bewilligung`: Während einer Sperre nach § 7 darf nicht bewilligt werden. Sonst folgt der Ausgang dem freien
  Ermessen; der Ausgang ist nie `zuErteilen`.
* `sbg_sperre_ohne_ausnahme_nein`: Für eine nicht ausgenommene Sammlung gilt: Während einer angeordneten Sammlung im Sammelgebiet
  und während der Festspiele in der Stadt Salzburg ist eine öffentliche Sammlung ohne Bescheid nach § 7 Abs 4 verboten, auch mit
  Bewilligung. Der Bescheid ersetzt die Bewilligung.
* `sbg_aufsuchen_auch_bewilligt_nein`, `sbg_ausschluss_auch_bewilligt_nein`, `sbg_berufung_auf_empfehlung_nein`: Das Aufsuchen von
  Schulen, Ämtern, Behörden und Betriebsstätten (§ 8 Abs 3), eine Sammlung entgegen einem Ausschluss nach § 7 Abs 3 und das Sammeln
  unter Berufung auf amtliche Empfehlungen (§ 6 Abs 3) sind auch mit Bewilligung verboten.
* `sbg_geschlossener_kreis_folgt_paragraph1`: Wo § 5 von der Bewilligung befreit, bleibt § 1 als Grenze; ob die Sammlung dann
  erlaubt ist, hängt an dieser Wertung.
* `sbg_ausnahme_ja`, `sbg_anzeige_versaeumt_offen`: Eine Sammlung nach § 3 Abs 1 steht dem Gesetz nicht entgegen. Wurde die Anzeige
  nach Abs 2 (Z 3 und 5, offener Personenkreis) versäumt, ist das eine Übertretung (§ 10 Abs 1); ob auch die Sammlung selbst
  verboten ist, sagt der Text nicht (`offen`).

## Nicht modelliert

Ein Teil der folgenden Punkte (Ausnahmen im Einzelnen, Aufsicht, Strafen, Übergang) ist in `SbgSG.Pflichten` ergänzt; was dort
fehlt, steht in dessen Kopf.

* § 1 bei bewilligten Sammlungen: die Behörde hat ihn bei der Bewilligung geprüft; das Modell prüft ihn dort nicht noch einmal.
* § 2 Abs 3 (Zeitungsaufrufe, Vereinsaufforderungen, Betriebsangehörige): in der Tatsache `oeffentlich` enthalten.
* Aufruf im Internet mit Kontonummer: § 2 Abs 1 erfasst „jede mündliche oder schriftliche Aufforderung“ und nimmt Zeitungsaufrufe aus
  (Abs 3), nennt aber kein Internet. Das Modell lässt das offen (`Grundlagen.Sammlungsrecht.netzaufrufBewilligungsfrei`); wer
  `oeffentlich` setzt, entscheidet diese Auslegungsfrage selbst.
* § 3 Abs 1 Z 1 bis 6 im Einzelnen: als Tatsache `ausgenommen` zusammengefasst.
* § 3 Abs 2 lit a bis c (wo anzuzeigen ist): nicht modelliert.
* § 6 Abs 1 und 2 (Formen, Tage, Gebiet): nicht modelliert.
* § 8 Abs 1 und 2 (Ausweise, Vorkehrungen), § 9 (Abrechnung, Belege) und § 10 Abs 1 (Verfall, Arrest, Vorrang des § 3b des
  Landes-Polizeistrafgesetzes), Abs 2 (Versuch): nicht modelliert.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 1, 3, 4, 5, 6 Abs 3, 7, 8 Abs 3, 10 SbgSG | `sbg_anzeige_grenze_vierzehn`, `sbg_sperre_ohne_ausnahme_nein`, `sbg_sperre_versagt_bewilligung`


namespace AustrianLawLean.SbgSG.Sammlung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende
open AustrianLawLean.Grundlagen.Sammlungsrecht

/-- Wofür nach dem Geltungsbeginn gefragt wird; jede Gruppe benutzt andere Paragraphen. -/
inductive Gegenstand where
  | verbot
  | anzeige
  | erteilung
  | zustaendigkeit
  | strafe
  deriving DecidableEq

/-- Geltungsbeginn der gebrauchten Fassungen (RIS-Metadaten, § 11): das späteste Inkrafttreten der Paragraphen der Gruppe
    (Verbot §§ 1 bis 8, mit § 3; Anzeige § 3 Abs 2; Erteilung §§ 1, 4, 7; Zuständigkeit § 4; Strafe § 10). -/
def geltungsbeginn : Gegenstand → Datum
  | .verbot => ⟨1999, 2, 27⟩
  | .anzeige => ⟨1999, 2, 27⟩
  | .erteilung => ⟨1969, 12, 20⟩
  | .zustaendigkeit => ⟨1969, 12, 20⟩
  | .strafe => ⟨2002, 1, 1⟩

/-- Die Behörde nach § 4 Abs 3 (a Bürgermeister, b Bezirksverwaltungsbehörde, c Landesregierung). -/
inductive Behoerde where
  | buergermeister
  | bezirk
  | landesregierung
  deriving DecidableEq

/-- Tatsachen über eine geplante oder durchgeführte Sammlung. Pflichtfelder, ohne Voreinstellung. -/
structure Sammlung where
  /-- öffentliche Sammlung nach § 2 Abs 1 und 2. Ob ein Aufruf im Internet oder mit Kontonummer darunter fällt, ist offen (Kopf). -/
  oeffentlich : Bool
  /-- Ausnahme nach § 3 Abs 1 Z 1 bis 6 (Bundes- oder Landesregierung, Schulen, Parteien, Kirchen, Rettungsorganisationen, Wanderzirkus) -/
  ausgenommen : Bool
  /-- Bewilligungsbescheid nach § 4 liegt vor -/
  bewilligt : Bool
  /-- angeordnete Sammlung läuft und dies ist ihr Sammelgebiet (§ 7 Abs 1), oder Stadt Salzburg während der Festspiele (Abs 2) -/
  sperre : Bool
  /-- Ausnahme-Bescheid der Landesregierung nach § 7 Abs 4 liegt vor -/
  sperreAusnahme : Bool
  /-- die Landesregierung hat für diese Zeit und diesen Ort Sammlungen ausgeschlossen (§ 7 Abs 3) -/
  ausgeschlossen : Bool
  /-- zum Sammeln werden Schulen, Ämter, Behörden, ihre Anstalten oder Betriebs- und Arbeitsstätten aufgesucht (§ 8 Abs 3) -/
  aufsuchen : Bool
  /-- gesammelt wird unter Berufung auf eine Befürwortung amtlicher Empfehlungen (§ 6 Abs 3) -/
  berufungAufEmpfehlung : Bool
  /-- in einer auf namentlich geladene Gäste beschränkten Versammlung unter diesen (§ 5) -/
  geschlossenerKreis : Bool
  /-- § 3 Abs 2: eine Sammlung nach Abs 1 Z 3 oder 5 ohne beschränkten Personenkreis, die nicht rechtzeitig angezeigt wurde -/
  anzeigeVersaeumt : Bool
  /-- § 1: wohltätiger, gemeinnütziger oder kultureller Zweck, der auf öffentliche Sammlungen angewiesen ist (Wertung) -/
  paragraph1 : Wertung := .offen

/-- Die Regel ohne Datum (`ja`: die §§ 1, 3 bis 8 stehen nicht entgegen, `nein`: verboten). § 3 Abs 1 nimmt aus dem Gesetz aus;
    die Anzeige nach § 3 Abs 2 bleibt für Z 3 und 5 Pflicht (versäumt: `offen`). Die Verbote der §§ 6 Abs 3, 7 und 8 Abs 3 gelten
    auch bei Bewilligung. Der Bescheid nach § 7 Abs 4 hebt nur die Sperre nach Abs 1 und 2 auf und ersetzt dann die Bewilligung.
    Im geschlossenen Kreis braucht es keine Bewilligung (§ 5); dort entscheidet § 1. -/
def verbotRegel (s : Sammlung) : Wertung :=
  if !s.oeffentlich then .ja
  else if s.ausgenommen then (if s.anzeigeVersaeumt then .offen else .ja)
  else if s.aufsuchen || s.berufungAufEmpfehlung || s.ausgeschlossen || (s.sperre && !s.sperreAusnahme) then .nein
  else if s.bewilligt || (s.sperre && s.sperreAusnahme) then .ja
  else if s.geschlossenerKreis then s.paragraph1
  else .nein

/-- Verbotsfreiheit am Tag `tag`; vor dem Geltungsbeginn keine Antwort. -/
def verbotFrei (tag : Datum) (s : Sammlung) : Option Wertung :=
  abGeltung (geltungsbeginn .verbot) tag (verbotRegel s)

/-- Die Zuständigkeit nach § 4 Abs 3 (Bereich der Sammlung und Zweck). `bereichGemeinde` und `bereichBezirk` sind Tatsachen
    über den örtlichen Bereich; `ortsinteresse` ist die Tatsache, dass sich das Interesse nur auf die Gemeinde beschränkt. Was
    in der Gemeinde bleibt, bleibt auch im Bezirk. -/
def zustaendigkeitRegel (bereichGemeinde bereichBezirk ortsinteresse : Bool) : Behoerde :=
  if bereichGemeinde && ortsinteresse then .buergermeister
  else if bereichGemeinde || bereichBezirk then .bezirk
  else .landesregierung

/-- Die Zuständigkeit am Tag `tag`. -/
def zustaendigkeit (tag : Datum) (bereichGemeinde bereichBezirk ortsinteresse : Bool) : Option Behoerde :=
  abGeltung (geltungsbeginn .zustaendigkeit) tag (zustaendigkeitRegel bereichGemeinde bereichBezirk ortsinteresse)

/-- Befund `sbg_zustaendigkeit_gemeinde_nur_mit_ortsinteresse`: Der Bürgermeister ist genau dann zuständig, wenn der Bereich nicht
    über die Gemeinde hinausreicht und das Interesse nur örtlich ist. -/
theorem sbg_zustaendigkeit_gemeinde_nur_mit_ortsinteresse (g b o : Bool) :
    zustaendigkeitRegel g b o = .buergermeister ↔ g = true ∧ o = true := by
  cases g <;> cases b <;> cases o <;> decide

/-- Befund: Ein Bereich über den Bezirk hinaus fällt immer an die Landesregierung. -/
theorem sbg_ueber_bezirk_landesregierung (o : Bool) : zustaendigkeitRegel false false o = .landesregierung := by
  simp [zustaendigkeitRegel]

example : zustaendigkeit ⟨1969, 12, 20⟩ true true true = some .buergermeister ∧
    zustaendigkeit ⟨1969, 12, 19⟩ true true true = none ∧ zustaendigkeitRegel true true false = .bezirk ∧
    zustaendigkeitRegel true false false = .bezirk := by
  decide

/-- § 3 Abs 2: Anzeige „zwei Wochen vor ihrem Beginn“, in Tagen gezählt (Lesart: 14) und zurückberechnet. `beginn` ist der
    erste Tag der Sammlung, `anzeige` der Tag der Anzeige. Antwort erst bei einem Beginn ab 2001 (`abGeltungFrist`). -/
def anzeigeRechtzeitig (beginn anzeige : Datum) : Option Wertung :=
  abGeltungFrist (geltungsbeginn .anzeige) beginn anzeige
    ((Fristfunktion.rueckwaertsBehoerde.ende (argKalender .offen) (beginn.toTag - 14)).rechtzeitig anzeige.toTag)

/-- Befund `sbg_anzeige_grenze_vierzehn`: Beginn Montag, 14. 6. 2027: der 14. Tag davor (31. 5., Montag) ist rechtzeitig, der
    13. nicht. Beginn Sonntag, 13. 6. 2027: der 14. Tag ist Sonntag, 30. 5.: Freitag, 28. 5., sicher, Samstag und Sonntag offen,
    Montag zu spät. Ist der 14. Tag Karfreitag (26. 3. 2027, Beginn 9. 4.) oder der 24. Dezember (Beginn 7. 1. 2027), ist auch an
    ihm offen, ebenso am Samstag (Beginn 12. 6.: 28. 5. sicher, 29. 5. offen, 30. 5. zu spät). -/
theorem sbg_anzeige_grenze_vierzehn :
    anzeigeRechtzeitig ⟨2027, 6, 14⟩ ⟨2027, 5, 31⟩ = some .ja ∧ anzeigeRechtzeitig ⟨2027, 6, 14⟩ ⟨2027, 6, 1⟩ = some .nein ∧
    anzeigeRechtzeitig ⟨2027, 6, 12⟩ ⟨2027, 5, 28⟩ = some .ja ∧ anzeigeRechtzeitig ⟨2027, 6, 12⟩ ⟨2027, 5, 29⟩ = some .offen ∧
    anzeigeRechtzeitig ⟨2027, 6, 12⟩ ⟨2027, 5, 30⟩ = some .nein ∧
    anzeigeRechtzeitig ⟨2027, 6, 13⟩ ⟨2027, 5, 28⟩ = some .ja ∧
    anzeigeRechtzeitig ⟨2027, 6, 13⟩ ⟨2027, 5, 29⟩ = some .offen ∧ anzeigeRechtzeitig ⟨2027, 6, 13⟩ ⟨2027, 5, 30⟩ = some .offen ∧
    anzeigeRechtzeitig ⟨2027, 6, 13⟩ ⟨2027, 5, 31⟩ = some .nein ∧
    anzeigeRechtzeitig ⟨2027, 4, 9⟩ ⟨2027, 3, 25⟩ = some .ja ∧
    anzeigeRechtzeitig ⟨2027, 4, 9⟩ ⟨2027, 3, 26⟩ = some .offen ∧ anzeigeRechtzeitig ⟨2027, 4, 9⟩ ⟨2027, 3, 27⟩ = some .nein ∧
    anzeigeRechtzeitig ⟨2027, 1, 7⟩ ⟨2026, 12, 23⟩ = some .ja ∧
    anzeigeRechtzeitig ⟨2027, 1, 7⟩ ⟨2026, 12, 24⟩ = some .offen ∧ anzeigeRechtzeitig ⟨2027, 1, 7⟩ ⟨2026, 12, 25⟩ = some .nein ∧
    anzeigeRechtzeitig ⟨1999, 3, 20⟩ ⟨1999, 2, 26⟩ = none := by
  decide

/-- § 4 Abs 1 und 2 mit § 7: während einer Sperre (ohne Bescheid nach Abs 4) oder bei einem Ausschluss nach Abs 3 darf nicht
    bewilligt werden; ohne glaubhaft gemachtes Erfordernis ist zu versagen (Lesart); sonst entscheidet das freie Ermessen. -/
def bewilligungRegel (glaubhaft : Bool) (ermessen : Wertung) (sperre sperreAusnahme ausgeschlossen : Bool) : Erteilungsausgang :=
  Erteilungsausgang.aus .voraussetzungenErfuellt
    (if ausgeschlossen || (sperre && !sperreAusnahme) || !glaubhaft then .nein else ermessen)

/-- Der Erteilungsausgang am Tag `tag`. -/
def bewilligungErgebnis (tag : Datum) (glaubhaft : Bool) (ermessen : Wertung) (sperre sperreAusnahme ausgeschlossen : Bool) :
    Option Erteilungsausgang :=
  abGeltung (geltungsbeginn .erteilung) tag (bewilligungRegel glaubhaft ermessen sperre sperreAusnahme ausgeschlossen)

/-- Befund `sbg_bewilligung_ohne_glaubhaftmachung_versagen`: Ohne Glaubhaftmachung ist zu versagen, gleich wie das Ermessen
    ausfällt. -/
theorem sbg_bewilligung_ohne_glaubhaftmachung_versagen (w : Wertung) (sp au ag : Bool) :
    bewilligungRegel false w sp au ag = .zuVersagen := by
  simp [bewilligungRegel, Erteilungsausgang.aus]

/-- Befund `sbg_sperre_versagt_bewilligung`: während einer Sperre ohne Bescheid nach § 7 Abs 4 oder bei einem Ausschluss nach
    Abs 3 darf nicht bewilligt werden, auch bei bejahtem Ermessen. -/
theorem sbg_sperre_versagt_bewilligung (w : Wertung) (g au sp : Bool) :
    bewilligungRegel g w true false au = .zuVersagen ∧ bewilligungRegel g w sp au true = .zuVersagen := by
  cases w <;> cases g <;> cases au <;> cases sp <;> decide

example : bewilligungRegel true .offen false false false = .offen ∧
    bewilligungErgebnis ⟨1969, 12, 20⟩ true .ja false false false = some .voraussetzungenErfuellt ∧
    bewilligungErgebnis ⟨1969, 12, 19⟩ true .ja false false false = none ∧
    bewilligungRegel true .ja true true false = .voraussetzungenErfuellt := by
  decide

/-- § 10 Abs 1: Geldstrafe bis zu 220 Euro, in ganzen Cent (Fassung LGBl. Nr. 46/2001). -/
def geldstrafeMaxCent (tag : Datum) : Option Nat := abGeltung (geltungsbeginn .strafe) tag 22000

/-- Beispiel: eine Straßensammlung in Salzburg ohne Bewilligung. -/
def beispielOhne : Sammlung := ⟨true, false, false, false, false, false, false, false, false, false, .offen⟩

/-- Beispiel: bewilligte Sammlung in der Stadt Salzburg während der Festspiele ohne Bescheid nach § 7 Abs 4. -/
def beispielFestspiele : Sammlung := ⟨true, false, true, true, false, false, false, false, false, false, .offen⟩

example : verbotFrei ⟨1999, 2, 27⟩ beispielOhne = some .nein ∧ verbotFrei ⟨1999, 2, 26⟩ beispielOhne = none ∧
    verbotFrei ⟨2027, 8, 2⟩ beispielFestspiele = some .nein ∧
    geldstrafeMaxCent ⟨2002, 1, 1⟩ = some 22000 ∧ geldstrafeMaxCent ⟨2001, 12, 31⟩ = none := by
  decide

example : verbotRegel { beispielFestspiele with sperreAusnahme := true, bewilligt := false } = .ja := by decide

/-- Befund `sbg_sperre_ohne_ausnahme_nein`: Während einer Sperre nach § 7 Abs 1 oder 2 ist eine öffentliche Sammlung ohne
    Bescheid nach Abs 4 verboten, auch mit Bewilligung. -/
theorem sbg_sperre_ohne_ausnahme_nein (s : Sammlung) (h1 : s.oeffentlich = true) (h2 : s.ausgenommen = false)
    (h3 : s.sperre = true) (h4 : s.sperreAusnahme = false) : verbotRegel s = .nein := by
  simp [verbotRegel, h1, h2, h3, h4]

/-- Befund `sbg_aufsuchen_auch_bewilligt_nein`: Das Aufsuchen nach § 8 Abs 3 ist auch mit Bewilligung verboten. -/
theorem sbg_aufsuchen_auch_bewilligt_nein (s : Sammlung) (h1 : s.oeffentlich = true) (h2 : s.ausgenommen = false)
    (h3 : s.aufsuchen = true) : verbotRegel s = .nein := by
  simp [verbotRegel, h1, h2, h3]

/-- Befund `sbg_berufung_auf_empfehlung_nein`: Das Sammeln unter Berufung auf amtliche Empfehlungen (§ 6 Abs 3) ist auch mit
    Bewilligung verboten. -/
theorem sbg_berufung_auf_empfehlung_nein (s : Sammlung) (h1 : s.oeffentlich = true) (h2 : s.ausgenommen = false)
    (h3 : s.berufungAufEmpfehlung = true) : verbotRegel s = .nein := by
  simp [verbotRegel, h1, h2, h3]

example : verbotRegel { beispielOhne with bewilligt := true, aufsuchen := true } = .nein ∧
    verbotRegel { beispielOhne with bewilligt := true, berufungAufEmpfehlung := true } = .nein ∧
    verbotRegel { beispielOhne with bewilligt := true } = .ja := by
  decide

/-- Befund `sbg_ausschluss_auch_bewilligt_nein`: Ein Ausschluss nach § 7 Abs 3 gilt trotz Bewilligung und trotz Bescheid nach
    Abs 4. -/
theorem sbg_ausschluss_auch_bewilligt_nein (s : Sammlung) (h1 : s.oeffentlich = true) (h2 : s.ausgenommen = false)
    (h3 : s.ausgeschlossen = true) : verbotRegel s = .nein := by
  simp [verbotRegel, h1, h2, h3]

example : verbotRegel { beispielFestspiele with sperreAusnahme := true, ausgeschlossen := true } = .nein := by decide

/-- Befund `sbg_geschlossener_kreis_folgt_paragraph1`: Unter namentlich geladenen Gästen braucht es ohne Sperre und ohne
    Aufsuchen keine Bewilligung; das Ergebnis ist die Wertung des § 1. -/
theorem sbg_geschlossener_kreis_folgt_paragraph1 (w : Wertung) :
    verbotRegel { beispielOhne with geschlossenerKreis := true, paragraph1 := w } = w := by
  cases w <;> decide

/-- Befund `sbg_ausnahme_ja`: Eine Sammlung nach § 3 Abs 1, bei der keine Anzeige versäumt wurde, steht dem Gesetz nicht
    entgegen. -/
theorem sbg_ausnahme_ja (s : Sammlung) (h : s.ausgenommen = true) (ha : s.anzeigeVersaeumt = false) : verbotRegel s = .ja := by
  simp [verbotRegel, h, ha]

/-- Befund `sbg_anzeige_versaeumt_offen`: Die versäumte Anzeige nach § 3 Abs 2 ist eine Übertretung (§ 10 Abs 1). Ob die Sammlung
    selbst dadurch verboten ist, sagt der Text nicht. -/
theorem sbg_anzeige_versaeumt_offen (s : Sammlung) (h1 : s.oeffentlich = true) (h2 : s.ausgenommen = true)
    (h3 : s.anzeigeVersaeumt = true) : verbotRegel s = .offen := by
  simp [verbotRegel, h1, h2, h3]

example : verbotRegel { beispielFestspiele with ausgenommen := true } = .ja ∧
    verbotRegel { beispielOhne with ausgenommen := true, anzeigeVersaeumt := true } = .offen := by
  decide

/-- Eine Ausnahme von der Sperre allein ersetzt keine Bewilligung; die Anzeigefrist wird erst bei
    einem Beginn ab 2001 gerechnet. -/
theorem sbg_grenzfaelle_sperre_zustaendigkeit_anzeige :
    verbotRegel ⟨true, false, false, false, true, false, false, false, false, false, .offen⟩ = .nein ∧
    anzeigeRechtzeitig ⟨1999, 3, 20⟩ ⟨1999, 2, 27⟩ = none ∧
    anzeigeRechtzeitig ⟨2001, 1, 12⟩ ⟨2000, 12, 29⟩ = some .ja ∧ anzeigeRechtzeitig ⟨2001, 1, 12⟩ ⟨2000, 12, 30⟩ = some .nein ∧
    zustaendigkeit ⟨2027, 5, 3⟩ false true false = some .bezirk ∧
    zustaendigkeit ⟨2027, 5, 3⟩ false false false = some .landesregierung ∧
    bewilligungErgebnis ⟨2027, 5, 3⟩ true .ja true false false = some .zuVersagen := by
  decide

end AustrianLawLean.SbgSG.Sammlung
