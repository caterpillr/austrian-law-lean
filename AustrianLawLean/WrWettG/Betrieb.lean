import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende

/-!
# Wiener Wettengesetz: Wettterminals, Wettreglement, Aufbewahrung, Aufsicht und höhere Strafen (§§ 14 bis 24)

Fassung: RIS, Wiener Landesrecht, geltende Fassung am 25. Dezember 2026 (Gesetzesnummer 20000511): § 14 (`LWI40012690`), § 15
(`LWI40012691`), § 16 (`LWI40011141`), § 17 (`LWI40012680`), § 18 (`LWI40012704`), § 19 (`LWI40012705`), § 20 (`LWI40012692`), § 23
(`LWI40012681`), § 24 (`LWI40014291`). Zum Geltungsbeginn verglichen: § 15 vom 7. Juli 2018 (`LWI40012679`), § 23 ab 14. Mai 2016
(`LWI40011148`) und ab 12. November 2016 (`LWI40011326`), § 24 ab 12. November 2016 (`LWI40011327`) und ab 7. Juli 2018
(`LWI40012682`).

Zitate (wörtlich, teils mit […] gekürzt):
* **§ 14 Abs 1:** „Die Hinzunahme, der Austausch oder die Stilllegung eines oder mehrerer Wettterminals ist der Behörde vorher
  anzuzeigen.“ **Abs 5:** „Hinzugenommene oder ausgetauschte Wettterminals dürfen erst nach Kenntnisnahme im Sinne des Abs. 3 betrieben
  werden.“
* **§ 15 Abs 4 lit b Satz 2:** „Bei mehreren Wettunternehmerinnen und Wettunternehmern müssen einfach nachvollziehbare Hinweise zur
  gezielten Auswahl enthalten sein.“
* **§ 15 Abs 6 Satz 2:** „Die Wirksamkeit der geänderten Regeln tritt erst mit schriftlicher Genehmigung (Erweiterung der Bewilligung)
  durch die Bewilligungsbehörde ein.“
* **§ 16 Satz 2:** „Das Wettbuch muss sieben Jahre lang aufbewahrt werden.“
* **§ 17 Abs 2:** „Die äußere Bezeichnung hat in gut sichtbarer Schrift den Namen der Wettunternehmerin oder des Wettunternehmers
  sowie einen unmissverständlichen Hinweis auf den Gegenstand der Bewilligung zu enthalten.“
* **§ 18 Abs 2:** „Die unentgeltliche Abgabe von Getränken, Speisen oder anderen geldwerten Leistungen an Wettkundinnen und
  Wettkunden ist in sämtlichen Betriebsstätten von Wettunternehmerinnen und Wettunternehmern verboten.“
* **§ 19 Abs 9 Satz 1:** „Wurde wegen des Aufenthaltes einer oder mehrerer minderjähriger Personen in einer Betriebsstätte bereits
  zwei Mal eine Verwaltungsstrafe rechtskräftig verhängt, kann die Behörde die Schaffung einer geeigneten Zutrittskontrolle gemäß Abs.
  2 2. Satz auch in Betriebsstätten mit ständiger Aufsicht anordnen.“
* **§ 20 Abs 3 Satz 2:** „Ein Duplikat des Wettscheines ist sieben Jahre lang ab dem Abschluss der Wette elektronisch
  aufzubewahren.“
* **§ 23 Abs 4 Satz 1:** „Über eine Verfügung nach Abs. 2 und Abs. 3 ist binnen eines Monats ein schriftlicher Bescheid zu erlassen,
  widrigenfalls die Verfügung als aufgehoben gilt.“
* **§ 24 Abs 5:** „Die Bestellung von verantwortlichen Beauftragten gemäß § 9 Abs. 2 und 3 des Verwaltungsstrafgesetzes 1991 - VStG,
  BGBl. Nr. 52/1991, in der Fassung BGBl. I Nr. 3/2008, für die Einhaltung dieses Gesetzes wird erst rechtswirksam, nachdem bei der
  Behörde eine schriftliche Mitteilung über die Bestellung samt einem Nachweis der Zustimmung der oder des Bestellten eingelangt
  ist.“
* **§ 24 Abs 7 Satz 1:** „Wenn es sich bei Übertretungen nach Abs. 1 Z 14 um schwerwiegende, wiederholte oder systematische
  Übertretungen oder eine Kombination davon handelt, beträgt die Geldstrafe bis zum Zweifachen der infolge der Übertretung erzielten
  Gewinne, soweit sich diese beziffern lassen, oder bis zu einer Millionen Euro.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Die Fassungen beginnen verschieden (RIS): §§ 14, 16, 18 Abs 2 und 20 Abs 3 (Duplikat) seit 14. Mai 2016; § 23 Abs 4 (damals Abs 5)
seit 12. November 2016; § 17 seit 7. Juli 2018; § 24 Abs 5 seit 7. Juli 2018 (LGBl. Nr. 40/2018; davor hatte § 24 nur Abs 1 bis 4);
§§ 15 Abs 2 bis 4 und 20 Abs 2 seit 7. Oktober 2018 (§ 30 Abs 3); § 19 Abs 9 seit 7. Jänner 2019 (§ 30 Abs 4); § 24 Abs 7 seit
7. August 2019, Abs 8 und 9 seit 1. September 2020. Die Funktionen mit Stichtag geben davor `none`, ebenso bei unmöglichen Daten
(Bescheid vor der Verfügung, Tag vor dem Abschluss der Wette, Tag vor der Bestellung). Die Bausteine ohne Stichtag (`beilagen`,
`zusatzNachweisGenuegt`, `anzeigeVorher`, `aenderungWirkt`, `aufbewahrungOhneBeginn`) geben den geltenden Text wieder.

Vom 14. Mai bis 11. November 2016 galt statt der Monatsfrist eine Frist von drei Tagen, und nur für die Beschlagnahme (dort § 23
Abs 5); diese Fassung ist nicht modelliert.

## Rechtsprechung

* **VwGH 29. 3. 2022, Ro 2020/02/0003**, und **VwGH 11. 12. 2025, Ro 2024/02/0010** (RS J09): Die ständige Aufsicht ist nur für die
  Zutrittskontrolle nach § 19 Abs 2 von Bedeutung (`WrWettG.Spielerschutz.staendigeAufsicht`); zu § 19 Abs 9 selbst fand die
  Abfrage nichts.
* **VwGH 22. 7. 2020, Ra 2020/02/0085** (ECLI:AT:VWGH:2020:RA2020020085.L00): Eine Bestellung verantwortlicher Beauftragter aus 2012,
  also vor dem Gesetz, blieb mit der weitergeltenden Berechtigung wirksam; eine neue Bestellung war nicht nötig (Tatzeit 2018, Tag
  nicht genannt). Ob für solche Bestellungen seit dem 7. Juli 2018 die Mitteilung nach § 24 Abs 5 nötig ist, sagt das Erkenntnis
  nicht; `beauftragteAbs5` gibt dafür ohne vollständige Mitteilung `offen`.
* **VwGH 11. 5. 2021, Ra 2020/02/0158** (ECLI:AT:VWGH:2021:RA2020020158.L00): Die Bestellung und die Zustimmung sind grundsätzlich
  formfrei; die Zustimmung muss nachweislich aus der Zeit vor der Tat stammen (§ 9 Abs 4 VStG). Nicht eigens modelliert.

Abgefragt (VwGH): `ris.py judikatur "WettenG Wr §14"`, `"… §15"`: je 0 Treffer; `"… §19"` und `"… §23"`: 46 Treffer, je 10 gesehen
(Zutrittskontrolle, Beschlagnahme, Verfahren; keiner zur Monatsfrist des § 23 Abs 4). Zu §§ 16, 17, 18, 20 und 24 Abs 7 bis 9 nicht
eigens abgefragt, außer `"WettenG Wr §24"` (46 Treffer, 10 gesehen: Livewetten, Bestrafungen, keiner zu Abs 7).

## Befunde

* **Die höhere Strafe für Verstöße gegen die Geldwäschepflichten hat zwei Deckel, deren Verhältnis der Wortlaut nicht nennt
  (`z14_offen_zwischen_den_deckeln`):** „bis zum Zweifachen der … Gewinne … oder bis zu einer Millionen Euro“. Unter dem kleineren
  Deckel ist der Betrag zulässig, über dem größeren nicht, dazwischen `offen`.
* **COVID-19:** Lief der Monat in die Zeit vom 22. März bis 30. April 2020, ist ein Bescheid nach dem rechnerischen Ende `offen`.
* **Ein Beschlagnahmebescheid kommt spät, wenn der Monat samt Verschiebung abgelaufen ist (`bescheid_zu_spaet`):** dann gilt die
  Verfügung als aufgehoben.

## Nicht modelliert

* § 14 Abs 3 und 4 (Kenntnisnahme, Untersagung als Verfahren), § 15 Abs 1, 5 und 7, § 19 Abs 3 (Inhalt der Aufzeichnung), Abs 4
  (Hinweisschild).
* Der Beginn der Aufbewahrung beim Wettbuch (§ 16) und bei den Identitätsdaten (§ 19 Abs 3): Der Text nennt keinen; das Modell sagt
  nur, dass innerhalb von sieben Jahren ab der Erhebung aufzubewahren ist, danach `offen`.
* § 18 Abs 3 (verantwortliche Person während der Betriebszeiten erreichbar und in angemessener Zeit anwesend).
* § 23 Abs 1, 7 und 9 (Befugnisse ohne Maß); Abs 2, 3, 5, 6 und 8 sowie § 24 Abs 2, 4 und 6 stehen in `Aufsicht`; die Verjährung
  (VStG).
* §§ 21 bis 21g (Geldwäscheprävention): in `Geldwaesche` und `Sorgfalt`; §§ 21h und 21i (Aufgaben der Behörde) nicht modelliert.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 14, 15, 16, 17, 18, 19 Abs 3 und 9, 20, 23 Abs 4, 24 Abs 5 bis 9 Wiener Wettengesetz, VwGH Ra 2020/02/0085 | `terminal_erst_nach_kenntnisnahme`, `z14_offen_zwischen_den_deckeln`, `bescheid_zu_spaet`

namespace AustrianLawLean.WrWettG.Betrieb

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

private def vor (stichtag ab : Datum) : Bool := Datum.lt stichtag ab

/-! ## § 14: Wettterminals -/

inductive Terminalvorgang where
  | hinzunahme
  | austausch
  | stilllegung
  deriving DecidableEq, Repr

/-- § 14 Abs 2 lit a bis d: die Beilagen der Anzeige. -/
inductive Beilage where
  | standortadressen
  | bonitaetsnachweis
  | gutachten
  | typUndSeriennummer
  deriving DecidableEq, Repr

/-- § 14 Abs 2: Welche Beilagen sind anzuschließen? Der Bonitätsnachweis nur bei Hinzunahme, bei Stilllegung nennt Abs 2 nichts. -/
def beilagen : Terminalvorgang → List Beilage
  | .hinzunahme => [.standortadressen, .bonitaetsnachweis, .gutachten, .typUndSeriennummer]
  | .austausch => [.standortadressen, .gutachten, .typUndSeriennummer]
  | .stilllegung => []

/-- § 14 Abs 2 lit b: Der zusätzliche Nachweis über 10 000 Euro je hinzugenommenem Terminal mit einer Laufzeit mindestens bis zum
    Ablauf des Tages, an dem die Bewilligung endet. -/
def zusatzNachweisGenuegt (terminals betragCent : Nat) (laeuftBis bewilligungEnde : Datum) : Bool :=
  decide (1000000 * terminals ≤ betragCent) && Datum.le bewilligungEnde laeuftBis

/-- § 14 Abs 1: Wurde vorher angezeigt? Am selben Tag bleibt es `offen` (Reihenfolge am Tag). -/
def anzeigeVorher (anzeige : Option Datum) (vorgang : Datum) : Wertung :=
  match anzeige with
  | none => .nein
  | some a => if Datum.lt a vorgang then .ja else if Datum.lt vorgang a then .nein else .offen

/-- § 14 Abs 5: Darf ein hinzugenommenes oder ausgetauschtes Terminal am Tag `betrieb` betrieben werden? Erst **nach** der
    schriftlichen Kenntnisnahme; am selben Tag `offen`. `ja` heißt nur: § 14 Abs 5 steht nicht entgegen. `none` vor dem
    14. Mai 2016. -/
def terminalBetrieb (kenntnisnahme : Option Datum) (betrieb : Datum) : Option Wertung :=
  if vor betrieb ⟨2016, 5, 14⟩ then none else some (anzeigeVorher kenntnisnahme betrieb)

/-! ## § 15: Wettreglement -/

inductive Taetigkeit where
  | buchmacher
  | totalisateur
  | vermittler
  deriving DecidableEq, Repr

/-- Inhalte des Wettreglements (§ 15 Abs 2 bis 4). -/
inductive Inhalt where
  | einsaetze          -- Abs 2 lit a
  | verbotMinderjaehrige -- lit b
  | suchtinformation   -- lit c
  | selbstsperre       -- lit d
  | oeffnungszeiten    -- lit e
  | gewinneinloesung   -- lit f
  | teilnahmeUndGewinnberechnung -- Abs 2a
  | vermittlungsvertrag -- Abs 3 lit a
  | gebuehrenUndAuszahlung -- Abs 3 lit b
  | wettartUndAbschluss -- Abs 4 lit a
  | nameDerAbnehmer     -- Abs 4 lit b
  | auswahlhinweis      -- Abs 4 lit b Satz 2, nur bei mehreren Abnehmern
  deriving DecidableEq, Repr

def grundinhalte : List Inhalt :=
  [.einsaetze, .verbotMinderjaehrige, .suchtinformation, .selbstsperre, .oeffnungszeiten, .gewinneinloesung]

/-- Die Zusätze je Tätigkeit. `mehrereAbnehmer`: Vermittlung an mehrere Wettunternehmerinnen oder Wettunternehmer; dann verlangt
    § 15 Abs 4 lit b Satz 2 auch Hinweise zur gezielten Auswahl. -/
def zusatzinhalte (mehrereAbnehmer : Bool) : Taetigkeit → List Inhalt
  | .buchmacher => [.teilnahmeUndGewinnberechnung]
  | .totalisateur => [.vermittlungsvertrag, .gebuehrenUndAuszahlung]
  | .vermittler =>
    [.wettartUndAbschluss, .nameDerAbnehmer] ++ (if mehrereAbnehmer then [.auswahlhinweis] else [])

/-- § 15 Abs 2 bis 4: Ist das Wettreglement vollständig für alle ausgeübten Tätigkeiten? **Lesart:** Wer mehrere Tätigkeiten
    ausübt, braucht die Zusätze jeder. `mehrereAbnehmer` zählt nur bei Vermittlung. `none` vor dem 7. Oktober 2018. -/
def reglementVollstaendig (stichtag : Datum) (taetigkeiten : List Taetigkeit) (mehrereAbnehmer : Bool) (inhalte : List Inhalt) :
    Option Bool :=
  if vor stichtag ⟨2018, 10, 7⟩ then none
  else some ((grundinhalte ++ taetigkeiten.flatMap (zusatzinhalte mehrereAbnehmer)).all inhalte.contains)

/-- § 15 Abs 6: Gilt eine Änderung am Tag `tag`? Erst mit schriftlicher Genehmigung (**Lesart:** ab dem Genehmigungstag). -/
def aenderungWirkt (genehmigt : Option Datum) (tag : Datum) : Bool :=
  genehmigt.any (fun g => Datum.le g tag)

/-! ## §§ 16, 19 Abs 3, 20: Aufbewahrung -/

/-- § 20 Abs 3: Das Duplikat ist sieben Jahre ab dem Abschluss der Wette aufzubewahren. **Lesart:** der Jahrestag zählt noch.
    `none` für Wetten vor dem 14. Mai 2016 und für Tage vor dem Abschluss. -/
def duplikatPflicht (abschluss tag : Datum) : Option Bool :=
  if vor abschluss ⟨2016, 5, 14⟩ || Datum.lt tag abschluss then none else some (Datum.le tag (Datum.plusJahre abschluss 7))

/-- §§ 16 und 19 Abs 3: Aufbewahrung sieben Jahre ohne genannten Beginn. Bis zum siebenten Jahrestag der Erhebung `ja` (ein späterer
    Beginn verlängert nur), danach `offen`. -/
def aufbewahrungOhneBeginn (erhoben tag : Datum) : Wertung :=
  if Datum.le tag (Datum.plusJahre erhoben 7) then .ja else .offen

/-- § 20 Abs 2 lit a bis h: die Angaben auf dem Wettschein. -/
def wettscheinAngaben : Nat := 8

/-- § 20 Abs 2: Fehlt keine der acht Angaben (lit a = 0 bis lit h = 7)? `none` vor dem 7. Oktober 2018 (lit h ist neu). -/
def wettscheinVollstaendig (stichtag : Datum) (vorhanden : List Nat) : Option Bool :=
  if vor stichtag ⟨2018, 10, 7⟩ then none else some ((List.range wettscheinAngaben).all vorhanden.contains)

/-! ## §§ 17 und 18: Kennzeichnung und Zugaben -/

/-- § 17 Abs 2 und 3: äußere Bezeichnung. Bei Vermittlung ist zusätzlich der Name der Abnehmerin oder des Abnehmers außerhalb
    **und** innen anzubringen. `deutlichLesbar`: „deutlich und dauerhaft“, „in gut sichtbarer Schrift“ (Wertung).
    `none` vor dem 7. Juli 2018. -/
def bezeichnungGenuegt (stichtag : Datum) (name gegenstand : Bool) (vermittlung abnehmerAussen abnehmerInnen : Bool)
    (deutlichLesbar : Wertung) : Option Wertung :=
  if vor stichtag ⟨2018, 7, 7⟩ then none
  else some (Wertung.und (Wertung.ofBool (name && gegenstand && (!vermittlung || (abnehmerAussen && abnehmerInnen))))
    deutlichLesbar)

/-- § 18 Abs 2: Darf man Wettkundinnen und Wettkunden etwas Geldwertes unentgeltlich geben? Nein. -/
def unentgeltlicheZugabeErlaubt (stichtag : Datum) : Option Bool :=
  if vor stichtag ⟨2016, 5, 14⟩ then none else some false

/-- § 19 Abs 9: Kann die Behörde auch bei ständiger Aufsicht eine Zutrittskontrolle anordnen? „kann“: Befugnis ab zwei
    rechtskräftigen Verwaltungsstrafen wegen Minderjähriger in einer Betriebsstätte. Nach § 19 Abs 8 gilt Abs 9 nicht für die
    dort ausgenommenen Tabakbetriebe (`trafikAusnahme`, `Spielerschutz.ausnahmeGilt`). `none` vor dem 7. Jänner 2019. -/
def anordnungMoeglich (stichtag : Datum) (rechtskraeftigeStrafen : Nat) (trafikAusnahme : Wertung) : Option Wertung :=
  if vor stichtag ⟨2019, 1, 7⟩ then none
  else some (Wertung.und (Wertung.ofBool (decide (2 ≤ rechtskraeftigeStrafen))) (Wertung.nicht trafikAusnahme))

/-! ## § 23 Abs 4: Bescheid über Beschlagnahme und Schließung -/

/-- Lief der Monat in die Zeit vom 22. März bis 30. April 2020? Für diese Zeit gab es Sonderregeln zu Fristen in Verwaltungsverfahren
    (COVID-19, Bundesrecht); ob und wie sie diese Entscheidungsfrist verlängerten, ist nicht geprüft. -/
def coronaBeruehrt (beginn ende : Datum) : Bool :=
  Datum.le beginn ⟨2020, 4, 30⟩ && Datum.le ⟨2020, 3, 22⟩ ende

/-- § 23 Abs 4: Ist der Bescheid am Tag `bescheid` rechtzeitig, wenn die Verfügung am Tag `verfuegung` erging? Ein Monat; fällt der
    letzte Tag auf einen freien Tag, ist offen, ob er rückt (§ 33 Abs 2 AVG sinngemäß oder nicht). `nein`: die Verfügung gilt als
    aufgehoben. `bescheid` ist der Tag, an dem der Bescheid als erlassen gilt: „auch dann […], wenn er gemäß § 19 des
    Zustellgesetzes wegen Unzustellbarkeit an die Behörde zurückgestellt worden ist“. `none` für Verfügungen vor dem
    12. November 2016 und für einen Bescheid vor der Verfügung. -/
def bescheidRechtzeitig (verfuegung bescheid : Datum) : Option Wertung :=
  let ende := Datum.plusMonate verfuegung 1
  if vor verfuegung ⟨2016, 11, 12⟩ || Datum.lt bescheid verfuegung then none
  else if coronaBeruehrt verfuegung ende && Datum.lt ende bescheid then some .offen
  else some (Fristende.rechtzeitigMitOderOhneVerschiebung ende bescheid)

/-! ## § 24: Beauftragte und höhere Strafe -/

/-- § 24 Abs 5: Steht diese Bestimmung der Bestellung verantwortlicher Beauftragter am Tag `tag` nicht entgegen? `ja` heißt
    nicht, dass die Bestellung wirksam ist: § 9 Abs 4 VStG (Zustimmung, Anordnungsbefugnis, Wohnsitz, abgegrenzter Bereich) ist
    nicht modelliert. Erst **nachdem** Mitteilung **und** Nachweis der Zustimmung eingelangt sind; am Tag des späteren Einlangens
    `offen`. Für Bestellungen vor dem 7. Juli 2018 (`bestellt`) verlangt das Modell die Mitteilung nicht sicher: ohne sie `offen`
    (VwGH Ra 2020/02/0085). `none` für Tage vor dem 7. Juli 2018 (davor gilt nur § 9 VStG) und vor der Bestellung. -/
def beauftragteAbs5 (bestellt : Datum) (mitteilung zustimmung : Option Datum) (tag : Datum) : Option Wertung :=
  if vor tag ⟨2018, 7, 7⟩ || Datum.lt tag bestellt then none
  else
    let erfuellt := Wertung.und (anzeigeVorher mitteilung tag) (anzeigeVorher zustimmung tag)
    some (if vor bestellt ⟨2018, 7, 7⟩ then (if erfuellt = .ja then .ja else .offen) else erfuellt)

def million : Nat := 100000000

/-- § 24 Abs 7: Ist eine Geldstrafe von `betrag` Cent für eine schwerwiegende, wiederholte oder systematische Übertretung nach Abs 1
    Z 14 zulässig? `gewinn`: die bezifferbaren erzielten Gewinne in Cent, `none` wenn sie sich nicht beziffern lassen. Deckel: eine
    Million oder das Zweifache; welcher bei beiden gilt, sagt der Wortlaut nicht. `none` für Tattage vor dem 7. August 2019
    (seither steht Abs 7 im Gesetz; der Grundrahmen davor ist nicht Gegenstand). -/
def z14Zulaessig (tattag : Datum) (gewinn : Option Nat) (betrag : Nat) : Option Wertung :=
  if vor tattag ⟨2019, 8, 7⟩ then none
  else some (match gewinn with
    | none => Wertung.ofBool (decide (betrag ≤ million))
    | some g => if betrag ≤ min million (2 * g) then .ja else if max million (2 * g) < betrag then .nein else .offen)

/-- § 24 Abs 8 und 9: Haftet die juristische Person für eine Übertretung nach Abs 1 Z 14 zu ihren Gunsten? Abs 8 verpflichtet
    („haben zu verhängen“), wenn eine Führungsperson selbst handelte; Abs 9 („können“), wenn deren mangelnde Aufsicht die Tat
    ermöglichte. Abs 8 und 9 stehen seit dem 1. September 2020 im Gesetz. -/
inductive Verantwortung where
  | strafePflicht
  | strafeMoeglich
  | keineNachAbs8und9
  deriving DecidableEq, Repr

def juristischeVerantwortung (tattag : Datum) (zugunsten vonFuehrungsperson aufsichtsmangelErmoeglicht : Bool) :
    Option Verantwortung :=
  if vor tattag ⟨2020, 9, 1⟩ then none
  else some (if zugunsten && vonFuehrungsperson then .strafePflicht
    else if zugunsten && aufsichtsmangelErmoeglicht then .strafeMoeglich
    else .keineNachAbs8und9)

/-! ## Sätze -/

/-- Ohne Kenntnisnahme darf ein neues oder ausgetauschtes Terminal nie betrieben werden. -/
theorem terminal_erst_nach_kenntnisnahme (t : Datum) (h : vor t ⟨2016, 5, 14⟩ = false) :
    terminalBetrieb none t = some .nein := by
  unfold terminalBetrieb anzeigeVorher
  rw [h]
  rfl

/-- Zwischen dem kleineren und dem größeren Deckel ist die Strafe offen. -/
theorem z14_offen_zwischen_den_deckeln (t : Datum) (g b : Nat) (ht : vor t ⟨2019, 8, 7⟩ = false)
    (h1 : min million (2 * g) < b) (h2 : b ≤ max million (2 * g)) : z14Zulaessig t (some g) b = some .offen := by
  unfold z14Zulaessig
  rw [ht]
  simp only [Bool.false_eq_true, ite_false]
  rw [ite_eq_right (by omega), ite_eq_right (by omega)]

/-- Ein Betrag bis zu beiden Deckeln ist zulässig, einer über beiden nie. -/
theorem z14_grenzen (t : Datum) (g b : Nat) (ht : vor t ⟨2019, 8, 7⟩ = false) :
    (b ≤ min million (2 * g) → z14Zulaessig t (some g) b = some .ja) ∧
    (max million (2 * g) < b → z14Zulaessig t (some g) b = some .nein) := by
  unfold z14Zulaessig
  rw [ht]
  constructor
  · intro h
    simp only [Bool.false_eq_true, ite_false, ite_eq_left h]
  · intro h
    have h1 : ¬ b ≤ min million (2 * g) := by omega
    simp only [Bool.false_eq_true, ite_false, ite_eq_right h1, ite_eq_left h]

/-- Außerhalb der COVID-19-Zeit: Ergeht der Bescheid nach dem rechnerischen Monatsende und auch nach dem auf den Werktag
verschobenen, ist er zu spät; die Verfügung gilt als aufgehoben. -/
theorem bescheid_zu_spaet (v b : Datum) (h1 : vor v ⟨2016, 11, 12⟩ = false) (h0 : Datum.lt b v = false)
    (h2 : coronaBeruehrt v (Datum.plusMonate v 1) = false) (h3 : (Datum.plusMonate v 1).toTag < b.toTag)
    (h4 : (Fristende.fristendeAvg33 (Datum.plusMonate v 1)).toTag < b.toTag) : bescheidRechtzeitig v b = some .nein := by
  unfold bescheidRechtzeitig Fristende.rechtzeitigMitOderOhneVerschiebung Fristende.Ende.aus
  simp only [h0, h1, h2, Bool.or_self, Bool.false_and, Bool.false_eq_true, ite_false]
  split
  · simp only [Fristende.Ende.rechtzeitig, Option.some.injEq]
    rw [decide_eq_false (show ¬ b.toTag ≤ (Datum.plusMonate v 1).toTag by omega)]
    rfl
  · simp only [Fristende.Ende.rechtzeitig]
    rw [ite_eq_right (show ¬ b.toTag ≤ (Datum.plusMonate v 1).toTag by omega), ite_eq_left h4]

/-- Vollständig ist ein Wettreglement nie ohne den Hinweis auf die Selbstsperre. -/
theorem ohne_selbstsperre_unvollstaendig (s : Datum) (ts : List Taetigkeit) (m : Bool) (inhalte : List Inhalt)
    (h : inhalte.contains .selbstsperre = false) : reglementVollstaendig s ts m inhalte ≠ some true := by
  unfold reglementVollstaendig
  split
  · simp
  · intro hh
    have := List.all_eq_true.mp (Option.some.inj hh) .selbstsperre (by simp [grundinhalte])
    rw [h] at this
    exact Bool.false_ne_true this

/-! ## Beispiele -/

example : beilagen .hinzunahme = [.standortadressen, .bonitaetsnachweis, .gutachten, .typUndSeriennummer] ∧
    beilagen .austausch = [.standortadressen, .gutachten, .typUndSeriennummer] ∧ beilagen .stilllegung = [] := by decide

/-- Drei Terminals: 30 000 Euro, Laufzeit mindestens bis zum letzten Tag der Bewilligung. -/
example : zusatzNachweisGenuegt 3 3000000 ⟨2028, 6, 30⟩ ⟨2028, 6, 30⟩ = true ∧
    zusatzNachweisGenuegt 3 2999999 ⟨2028, 6, 30⟩ ⟨2028, 6, 30⟩ = false ∧
    zusatzNachweisGenuegt 3 3000000 ⟨2028, 6, 29⟩ ⟨2028, 6, 30⟩ = false := by decide

example : terminalBetrieb (some ⟨2026, 3, 1⟩) ⟨2026, 3, 2⟩ = some .ja ∧
    terminalBetrieb (some ⟨2026, 3, 2⟩) ⟨2026, 3, 2⟩ = some .offen ∧
    terminalBetrieb (some ⟨2026, 3, 3⟩) ⟨2026, 3, 2⟩ = some .nein ∧
    terminalBetrieb none ⟨2016, 5, 13⟩ = none := by decide

example : reglementVollstaendig ⟨2026, 1, 1⟩ [.buchmacher] false (grundinhalte ++ [.teilnahmeUndGewinnberechnung]) = some true ∧
    reglementVollstaendig ⟨2026, 1, 1⟩ [.buchmacher] false grundinhalte = some false ∧
    reglementVollstaendig ⟨2026, 1, 1⟩ [.totalisateur] false (grundinhalte ++ [.vermittlungsvertrag]) = some false ∧
    reglementVollstaendig ⟨2026, 1, 1⟩ [.vermittler] false (grundinhalte ++ [.wettartUndAbschluss, .nameDerAbnehmer]) = some true ∧
    reglementVollstaendig ⟨2026, 1, 1⟩ [.vermittler] true (grundinhalte ++ [.wettartUndAbschluss, .nameDerAbnehmer]) = some false ∧
    reglementVollstaendig ⟨2026, 1, 1⟩ [.vermittler] true
      (grundinhalte ++ [.wettartUndAbschluss, .nameDerAbnehmer, .auswahlhinweis]) = some true ∧
    reglementVollstaendig ⟨2026, 1, 1⟩ [.buchmacher, .vermittler] false
      (grundinhalte ++ [.teilnahmeUndGewinnberechnung]) = some false ∧
    reglementVollstaendig ⟨2018, 10, 6⟩ [] false grundinhalte = none := by decide

example : aenderungWirkt (some ⟨2026, 5, 4⟩) ⟨2026, 5, 3⟩ = false ∧ aenderungWirkt (some ⟨2026, 5, 4⟩) ⟨2026, 5, 4⟩ = true ∧
    aenderungWirkt none ⟨2026, 5, 4⟩ = false := by decide

example : duplikatPflicht ⟨2020, 2, 29⟩ ⟨2027, 2, 28⟩ = some true ∧ duplikatPflicht ⟨2020, 2, 29⟩ ⟨2027, 3, 1⟩ = some false ∧
    duplikatPflicht ⟨2016, 5, 14⟩ ⟨2019, 1, 1⟩ = some true ∧ duplikatPflicht ⟨2016, 5, 13⟩ ⟨2019, 1, 1⟩ = none ∧
    duplikatPflicht ⟨2020, 2, 29⟩ ⟨2020, 2, 29⟩ = some true ∧ duplikatPflicht ⟨2020, 2, 29⟩ ⟨2020, 2, 28⟩ = none ∧
    aufbewahrungOhneBeginn ⟨2019, 5, 2⟩ ⟨2026, 5, 2⟩ = .ja ∧ aufbewahrungOhneBeginn ⟨2019, 5, 2⟩ ⟨2026, 5, 3⟩ = .offen := by decide

example : wettscheinVollstaendig ⟨2026, 1, 1⟩ [0, 1, 2, 3, 4, 5, 6, 7] = some true ∧
    wettscheinVollstaendig ⟨2026, 1, 1⟩ [0, 1, 2, 3, 4, 5, 6] = some false ∧
    wettscheinVollstaendig ⟨2018, 10, 6⟩ [0, 1, 2, 3, 4, 5, 6] = none := by decide

example : bezeichnungGenuegt ⟨2026, 1, 1⟩ true true false false false .ja = some .ja ∧
    bezeichnungGenuegt ⟨2026, 1, 1⟩ true true true true false .ja = some .nein ∧
    bezeichnungGenuegt ⟨2026, 1, 1⟩ true true true true true .ja = some .ja ∧
    bezeichnungGenuegt ⟨2026, 1, 1⟩ true true false false false .offen = some .offen ∧
    bezeichnungGenuegt ⟨2026, 1, 1⟩ true false false false false .ja = some .nein := by decide

example : unentgeltlicheZugabeErlaubt ⟨2026, 1, 1⟩ = some false ∧ unentgeltlicheZugabeErlaubt ⟨2016, 5, 13⟩ = none := by decide

example : anordnungMoeglich ⟨2026, 1, 1⟩ 1 .nein = some .nein ∧ anordnungMoeglich ⟨2026, 1, 1⟩ 2 .nein = some .ja ∧
    anordnungMoeglich ⟨2026, 1, 1⟩ 2 .ja = some .nein ∧ anordnungMoeglich ⟨2026, 1, 1⟩ 2 .offen = some .offen ∧
    anordnungMoeglich ⟨2019, 1, 6⟩ 2 .nein = none := by decide

/-- Verfügung am 2. März: Bescheid bis 2. April; am 3. April zu spät (der 2. April 2026 ist ein Donnerstag). Verfügung am 4. März:
    der 4. April 2026 ist ein Samstag, bis 7. April (nach Ostermontag) offen. -/
example : bescheidRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 4, 2⟩ = some .ja ∧ bescheidRechtzeitig ⟨2026, 3, 4⟩ ⟨2026, 4, 4⟩ = some .ja ∧
    bescheidRechtzeitig ⟨2026, 3, 4⟩ ⟨2026, 4, 7⟩ = some .offen ∧
    bescheidRechtzeitig ⟨2026, 3, 4⟩ ⟨2026, 4, 8⟩ = some .nein := by decide

/-- Ein Bescheid vor der Verfügung ist unmöglich; Verfügungen vor dem 12. November 2016 sind nicht gerechnet. -/
example : bescheidRechtzeitig ⟨2026, 3, 4⟩ ⟨2026, 3, 3⟩ = none ∧ bescheidRechtzeitig ⟨2026, 3, 4⟩ ⟨2026, 3, 4⟩ = some .ja ∧
    bescheidRechtzeitig ⟨2016, 11, 11⟩ ⟨2016, 11, 20⟩ = none ∧ bescheidRechtzeitig ⟨2016, 11, 12⟩ ⟨2016, 11, 20⟩ = some .ja := by
  decide

/-- Verfügung am 2. März 2020: Der Monat läuft in die COVID-19-Zeit, ein späterer Bescheid ist `offen`; ein Jahr davor nicht. -/
example : bescheidRechtzeitig ⟨2020, 3, 2⟩ ⟨2020, 5, 20⟩ = some .offen ∧ bescheidRechtzeitig ⟨2020, 3, 2⟩ ⟨2020, 4, 2⟩ = some .ja ∧
    bescheidRechtzeitig ⟨2019, 3, 4⟩ ⟨2019, 5, 20⟩ = some .nein := by decide

example : beauftragteAbs5 ⟨2026, 3, 1⟩ (some ⟨2026, 3, 1⟩) (some ⟨2026, 3, 5⟩) ⟨2026, 3, 6⟩ = some .ja ∧
    beauftragteAbs5 ⟨2026, 3, 1⟩ (some ⟨2026, 3, 1⟩) (some ⟨2026, 3, 5⟩) ⟨2026, 3, 5⟩ = some .offen ∧
    beauftragteAbs5 ⟨2026, 3, 1⟩ (some ⟨2026, 3, 1⟩) none ⟨2026, 3, 6⟩ = some .nein ∧
    beauftragteAbs5 ⟨2026, 3, 1⟩ none none ⟨2026, 2, 28⟩ = none := by decide

/-- Vor dem 7. Juli 2018 gibt es § 24 Abs 5 nicht. Eine 2012 bestellte Person ohne Mitteilung bleibt danach `offen`, eine am
    7. Juli 2018 bestellte braucht die Mitteilung. -/
example : beauftragteAbs5 ⟨2012, 4, 2⟩ none none ⟨2017, 6, 1⟩ = none ∧ beauftragteAbs5 ⟨2012, 4, 2⟩ none none ⟨2018, 7, 6⟩ = none ∧
    beauftragteAbs5 ⟨2012, 4, 2⟩ none none ⟨2018, 7, 7⟩ = some .offen ∧
    beauftragteAbs5 ⟨2018, 7, 6⟩ none none ⟨2019, 1, 1⟩ = some .offen ∧
    beauftragteAbs5 ⟨2018, 7, 7⟩ none none ⟨2019, 1, 1⟩ = some .nein ∧
    beauftragteAbs5 ⟨2012, 4, 2⟩ (some ⟨2018, 7, 8⟩) (some ⟨2018, 7, 8⟩) ⟨2018, 7, 9⟩ = some .ja := by decide

/-- Gewinn 800 000 Euro: bis 1 Million ja, bis 1,6 Millionen offen, darüber nein. Gewinn 200 000 Euro: bis 400 000 ja, bis
    1 Million offen. Gewinn nicht bezifferbar: 1 Million. -/
example : z14Zulaessig ⟨2026, 1, 1⟩ (some 80000000) 100000000 = some .ja ∧
    z14Zulaessig ⟨2026, 1, 1⟩ (some 80000000) 160000000 = some .offen ∧
    z14Zulaessig ⟨2026, 1, 1⟩ (some 80000000) 160000001 = some .nein ∧
    z14Zulaessig ⟨2026, 1, 1⟩ (some 20000000) 40000000 = some .ja ∧
    z14Zulaessig ⟨2026, 1, 1⟩ (some 20000000) 40000001 = some .offen ∧
    z14Zulaessig ⟨2026, 1, 1⟩ none 100000001 = some .nein ∧
    z14Zulaessig ⟨2019, 8, 6⟩ none 1 = none := by decide

example : juristischeVerantwortung ⟨2026, 1, 1⟩ true true false = some .strafePflicht ∧
    juristischeVerantwortung ⟨2026, 1, 1⟩ true false true = some .strafeMoeglich ∧
    juristischeVerantwortung ⟨2026, 1, 1⟩ false true true = some .keineNachAbs8und9 ∧
    juristischeVerantwortung ⟨2026, 1, 1⟩ true false false = some .keineNachAbs8und9 ∧
    juristischeVerantwortung ⟨2020, 8, 31⟩ true true false = none := by decide

/-- Die zusätzlichen Inhalte je Tätigkeit; das Reglement ab 7. Oktober 2018; am Tag der Bestellung gibt es schon ein Ergebnis. -/
example : zusatzinhalte false .totalisateur = [.vermittlungsvertrag, .gebuehrenUndAuszahlung] ∧
    zusatzinhalte false .vermittler = [.wettartUndAbschluss, .nameDerAbnehmer] ∧
    reglementVollstaendig ⟨2018, 10, 6⟩ [] false [] = none ∧
    (reglementVollstaendig ⟨2018, 10, 7⟩ [] false []).isSome = true ∧
    (beauftragteAbs5 ⟨2026, 3, 1⟩ none none ⟨2026, 3, 1⟩).isSome = true := by decide

end AustrianLawLean.WrWettG.Betrieb
