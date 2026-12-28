import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Kärntner Fischereigesetz (K-FG): Ausübung im Revier und Fischereipacht (§§ 12, 15 bis 19)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Kärnten, K-FG (Gesetzesnummer 20000023), geltende Fassung am 27. Dezember 2026: § 12
(`LKT40011423`, ab 14. April 2017), § 15 (`LKT40001742`), § 16 (`LKT40001743`), § 17 (`LKT40016968`, ab 23. September
2022), § 18 (`LKT40001745`), § 19 (`LKT40001746`); § 65 (`LKT40001789`).

Zitate (Wortlaut aus dem RIS-Text):
* **§ 12 Abs 1:** „Die Fischerei darf eigenverantwortlich in Fischereirevieren nur von Personen ausgeübt werden, die voll
  handlungsfähig und die Inhaber einer Jahresfischerkarte (§ 26 Abs. 1) sind.“
* **§ 12 Abs 3 Satz 4:** „Nach Ablauf von drei Monaten ab Einlangen der Anzeige kann eine Unwirksamerklärung nicht mehr
  erfolgen; die Bestellung gilt als endgültig zur Kenntnis genommen.“
* **§ 15 Abs 3:** „Fischereipachtverträge sind binnen zwei Wochen nach ihrem Abschluß vom Pächter der
  Bezirksverwaltungsbehörde anzuzeigen. Weist der Pächter nicht die erforderliche Eignung (§ 17) auf oder widerspricht der
  Vertrag den Bestimmungen dieses Gesetzes … hat die Bezirksverwaltungsbehörde dies innerhalb von drei Monaten nach der
  Anzeige mit Bescheid festzustellen. Diese Feststellung hat die Nichtigkeit des Vertrages zur Folge.“
* **§ 16:** „(1) Die Pachtdauer von Fischereipachtverträgen beträgt mindestens fünf Jahre. (2) Das Pachtjahr dauert vom
  1. Jänner bis zum 31. Dezember des Jahres.“
* **§ 17 Abs 1 lit b:** „die bereits während mindestens drei Jahren ununterbrochen Inhaber einer Jahresfischerkarte eines
  österreichischen Landes oder die während mindestens drei Jahren ununterbrochen Inhaber einer Jahresfischerkarte oder
  einer sonstigen Bescheinigung, die gleichartige Rechte vermittelt, eines Mitgliedstaates der Europäischen Union oder
  eines Vertragsstaates des Abkommens über den Europäischen Wirtschaftsraum waren“.
* **§ 18 Abs 1:** „Die Unterverpachtung der Berechtigung zur Ausübung der Fischerei ist nur zulässig, wenn a) die
  Unterverpachtung im Fischereipachtvertrag vorgesehen ist, b) der Unterpächter die Voraussetzungen nach § 17 erfüllt
  und c) die Unterverpachtung den Interessen einer geordneten Fischereiwirtschaft (§ 20 Abs 1) nicht widerspricht.“
* **§ 19 Abs 1:** „Die Bezirksverwaltungsbehörde hat einen Fischereipachtvertrag vor Ablauf der Pachtdauer aufzulösen,
  wenn …“
* **§ 65 Abs 6:** „Die vor dem Inkrafttreten dieses Gesetzes abgeschlossenen Fischereipachtverträge bleiben durch dieses
  Gesetz unberührt. Für die Neuverpachtung, die Verlängerung, die Änderung, die Ergänzung, die Auflösung und die Kündigung
  solcher Fischereipachtverträge finden die Bestimmungen dieses Gesetzes Anwendung.“

## Geltungsbeginn

Funktionen mit Datum gelten ab 23. September 2022, der jüngsten der gelesenen Fassungen (§ 17, `inkraft`); frühere
Fassungen sind nicht gelesen: `none`. Alte Verträge bleiben unberührt (§ 65 Abs 6).

## Rechtsprechung

RIS-Abfragen am 27. Dezember 2026. Norm ‚FischereiG Krnt 2000‘ (VwGH, Rechtssätze; LVwG): VwGH vier Rechtssätze, davon zwei zu § 16;
LVwG vier Entscheidungen (zu §§ 39, 49, 51, 52; keine zu den hier gerechneten Regeln). Die Rechtssätze zu § 16 ergingen zur
früheren Fassung (Regeldauer zehn, verkürzt mindestens fünf Jahre):

* VwGH 19. 12. 2006, 2006/03/0167, ECLI:AT:VWGH:2006:2006030167.X02: Unzulässig sei eine Abrede, »etwa einer unbestimmten Pachtdauer mit jährlichem Kündigungsrecht«.
  Auf die geltende Mindestdauer übertragen wäre das eine **Analogie**; das Modell sagt für jeden unbefristeten Vertrag
  `offen` (`pachtdauer_unbefristet`).

## Lesarten

* **§ 16:** Beginnt der Vertrag nicht am 1. Jänner, ist zwischen fünf Zeitjahren und dem Ende des fünften vollen Pachtjahres
  (1. Jänner bis 31. Dezember, Abs 2) offen, was Abs 1 verlangt. Unter fünf Zeitjahren genügt die Dauer jedenfalls nicht.

## Befunde

* **Drei Karteijahre müssen ununterbrochen sein (`paechterEignung_karte`):** Am dritten Jahrestag genügt es, am Tag davor
  nicht. Ein früherer abgeschlossener Zeitraum zählt auch (`paechterEignung_frueher`).
* **Die Auflösung ist Pflicht (`aufloesungPflicht`):** „hat … aufzulösen“, anders als in Salzburg, wo der Verband
  auflösen kann.
* **Die Feststellung der Nichtigkeit hat eine Frist ohne genannte Folge (`feststellungNochMoeglich`):** drei Monate nach der
  Anzeige; danach sagt das Modell `offen`.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 12 Abs 3 Satz 4 ordnet für die Bestellung eines Fischereiverwalters an, dass nach drei Monaten keine Unwirksamerklärung
  mehr erfolgen kann (`verwalterUnwirksamErklaerbar`). § 15 Abs 3 setzt für die Feststellung der Nichtigkeit eines
  Pachtvertrags ebenfalls drei Monate, nennt aber keine Folge des Ablaufs. Ob die Behörde danach noch feststellen darf, lässt
  der Text offen (`feststellungNochMoeglich`).

## Nicht modelliert

* § 2 Abs 2 (ausgenommene künstliche Wasseransammlungen für Zucht oder in eingefriedeten Gärten und Anlagen): Alle
  Funktionen setzen ein Gewässer im Geltungsbereich voraus.
* § 13 und § 14 (Ausübung in Eigen- und Gemeinschaftsrevieren, Versteigerung), § 15 Abs 2 (Inhalt nur als
  `schriftlich`), Abs 4 und 5, § 17 Abs 1a (Gleichstellung: Tatsache `euEwr`), Abs 2 Satz 1 und lit c (öffentliche
  Interessen), Abs 3 (juristische Person), § 19 Abs 2 (Fortsetzung durch Mitpächter).
* Ob die Aufforderungen „wiederholt“ waren und die Bestrafungen rechtskräftig sind: Eingaben.
-/

-- Modultabelle: K-FG §§ 12, 15 bis 19 (Ausübung im Revier, Fischereipacht) | `paechterEignung_karte`, `aufloesungPflicht`

namespace AustrianLawLean.KtnFischG.Pacht

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigAvgOderArt5 rechtzeitigMitOderOhneVerschiebung)

/-- Die jüngste der gelesenen Fassungen (§ 17). -/
def inkraft : Datum := ⟨2022, 9, 23⟩

/-- `none` vor dem Geltungsbeginn. -/
def abGeltung {α : Type} (stichtag : Datum) (x : α) : Option α :=
  if Datum.lt stichtag inkraft then none else some x

/-! ## Ausübung und Fischereiverwalter (§ 12) -/

/-- § 12 Abs 1: Eigenverantwortlich darf nur fischen, wer voll handlungsfähig ist und eine Jahresfischerkarte hat. -/
def darfEigenverantwortlich (vollHandlungsfaehig jahresfischerkarte : Bool) : Bool :=
  vollHandlungsfaehig && jahresfischerkarte

theorem eigenverantwortlich_braucht_beides (v k : Bool) :
    darfEigenverantwortlich v k = true ↔ v = true ∧ k = true := by cases v <;> cases k <;> decide

/-- Wem das Fischereirecht zusteht. -/
inductive Berechtigter where
  | einzelperson (erfuelltAbs1 : Bool)
  | mehrheit
  | juristisch
  deriving DecidableEq, Repr

/-- § 12 Abs 2: Muss ein Fischereiverwalter bestellt werden? Nur ohne Verpachtung. -/
def verwalterNoetig (b : Berechtigter) (verpachtet : Bool) : Bool :=
  !verpachtet && (match b with
    | .einzelperson e => !e
    | .mehrheit | .juristisch => true)

theorem verpachtet_kein_verwalter (b : Berechtigter) : verwalterNoetig b true = false := rfl

theorem verwalter_faelle :
    verwalterNoetig (.einzelperson true) false = false ∧ verwalterNoetig (.einzelperson false) false = true ∧
    verwalterNoetig .mehrheit false = true ∧ verwalterNoetig .juristisch false = true := by decide

/-- § 12 Abs 3 Satz 4: Kann die Bestellung noch für unwirksam erklärt werden (drei Monate ab Einlangen der Anzeige)? Höchstfrist der Behörde: Ob ein Ende am freien Tag verschoben wird, ist offen. -/
def verwalterUnwirksamErklaerbar (einlangen bescheid : Datum) : Option Wertung :=
  abGeltung einlangen (rechtzeitigMitOderOhneVerschiebung (einlangen.plusMonate 3) bescheid)

theorem verwalter_frist_grenze :
    verwalterUnwirksamErklaerbar ⟨2026, 3, 2⟩ ⟨2026, 6, 2⟩ = some ja ∧
    verwalterUnwirksamErklaerbar ⟨2026, 3, 2⟩ ⟨2026, 6, 3⟩ = some nein := by decide +kernel

/-- Fristende am Samstag, 4. Juli 2026: Am Montag ist es offen. -/
theorem verwalter_frist_wochenende :
    verwalterUnwirksamErklaerbar ⟨2026, 4, 4⟩ ⟨2026, 7, 4⟩ = some ja ∧ verwalterUnwirksamErklaerbar ⟨2026, 4, 4⟩ ⟨2026, 7, 6⟩ = some offen ∧
    verwalterUnwirksamErklaerbar ⟨2026, 4, 4⟩ ⟨2026, 7, 7⟩ = some nein := by decide +kernel

/-! ## Vertrag, Anzeige und Nichtigkeit (§§ 15, 16) -/

/-- § 15 Abs 1: Die Berechtigung darf nur in ihrer Gesamtheit verpachtet werden; räumliche Teile an verschiedene Pächter nur,
wenn jeder verbleibende Teil für sich § 5 Abs 2 erfüllt. -/
def verpachtungUmfangZulaessig (ganz raeumlicheTeile : Bool) (jederTeilRevierfaehig : Wertung) : Wertung :=
  if ganz then ja else if raeumlicheTeile then jederTeilRevierfaehig else nein

theorem ktn_pacht_umfang_faelle :
    verpachtungUmfangZulaessig true false nein = ja ∧ verpachtungUmfangZulaessig false true offen = offen ∧
    verpachtungUmfangZulaessig false false ja = nein := by decide

/-- § 15 Abs 3 Satz 1: Anzeige durch den Pächter „binnen zwei Wochen“. -/
def vertragsanzeigeRechtzeitig (abschluss eingang : Datum) : Option Wertung :=
  abGeltung abschluss (rechtzeitigAvgOderArt5 (abschluss.plusTage 14) eingang)

theorem vertragsanzeige_grenze :
    vertragsanzeigeRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 16⟩ = some ja ∧
    vertragsanzeigeRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 17⟩ = some nein := by decide +kernel

/-- § 15 Abs 3 Satz 2: Kann die Behörde die Nichtigkeit noch feststellen? Innerhalb von drei Monaten nach der Anzeige `ja`.
Danach `offen`: Der Text nennt keine Folge des Ablaufs, anders als § 12 Abs 3 Satz 4 für den Fischereiverwalter („kann eine
Unwirksamerklärung nicht mehr erfolgen“, `verwalterUnwirksamErklaerbar`). Ob die Frist nur eine Ordnungsfrist ist, sagt das
Gesetz nicht. -/
def feststellungNochMoeglich (anzeige bescheid : Datum) : Option Wertung :=
  abGeltung anzeige (Wertung.oder (rechtzeitigMitOderOhneVerschiebung (anzeige.plusMonate 3) bescheid) offen)

theorem feststellung_grenze :
    feststellungNochMoeglich ⟨2026, 3, 2⟩ ⟨2026, 6, 2⟩ = some ja ∧
    feststellungNochMoeglich ⟨2026, 3, 2⟩ ⟨2026, 6, 3⟩ = some offen := by decide +kernel

/-- Fristende am Samstag, 4. Juli 2026: Bis dahin `ja`, danach `offen`. -/
theorem feststellung_wochenende :
    feststellungNochMoeglich ⟨2026, 4, 4⟩ ⟨2026, 7, 4⟩ = some ja ∧ feststellungNochMoeglich ⟨2026, 4, 4⟩ ⟨2026, 7, 6⟩ = some offen ∧
    feststellungNochMoeglich ⟨2026, 4, 4⟩ ⟨2026, 7, 7⟩ = some offen := by decide +kernel

/-- Ab dem Fristende sagt das Modell nie `nein`, anders als beim Fischereiverwalter. -/
theorem feststellung_und_verwalter_nach_ablauf :
    feststellungNochMoeglich ⟨2026, 3, 2⟩ ⟨2026, 9, 1⟩ = some offen ∧
    verwalterUnwirksamErklaerbar ⟨2026, 3, 2⟩ ⟨2026, 9, 1⟩ = some nein := by decide +kernel

/-- § 16 Abs 1 und 2: Die Pachtdauer beträgt mindestens fünf Jahre: Unter fünf Zeitjahren (letzter Tag vor dem Tag vor dem
fünften Jahrestag) `nein`. Bei Beginn am 1. Jänner genügen fünf Zeitjahre. Sonst `offen`, bis der Vertrag das fünfte volle
Pachtjahr (31. Dezember) erfasst, dann `ja`. `letzterTag = none`: auf unbestimmte Zeit, `offen` (Analogie zu VwGH
2006/03/0167, Dateikopf). -/
def pachtdauerGenuegt (beginn : Datum) (letzterTag : Option Datum) : Option Wertung :=
  abGeltung beginn
    (match letzterTag with
     | none => offen
     | some l =>
       if Datum.lt l (beginn.plusJahre 5).vortag then nein
       else if (beginn.monat = 1 ∧ beginn.tag = 1) ∨ Datum.le ⟨beginn.jahr + 5, 12, 31⟩ l then ja
       else offen)

theorem pachtdauer_grenze :
    pachtdauerGenuegt ⟨2026, 1, 1⟩ (some ⟨2030, 12, 31⟩) = some ja ∧
    pachtdauerGenuegt ⟨2026, 1, 1⟩ (some ⟨2030, 12, 30⟩) = some nein := by decide +kernel

/-- Beginn am 1. Juni 2026: Fünf Zeitjahre bis 31. Mai 2031 sind `offen`, erst bis 31. Dezember 2031 `ja`. -/
theorem pachtdauer_mitten_im_jahr :
    pachtdauerGenuegt ⟨2026, 6, 1⟩ (some ⟨2031, 5, 30⟩) = some nein ∧
    pachtdauerGenuegt ⟨2026, 6, 1⟩ (some ⟨2031, 5, 31⟩) = some offen ∧
    pachtdauerGenuegt ⟨2026, 6, 1⟩ (some ⟨2031, 12, 30⟩) = some offen ∧
    pachtdauerGenuegt ⟨2026, 6, 1⟩ (some ⟨2031, 12, 31⟩) = some ja := by decide +kernel

/-- Lesart des Modells: Ein unbefristeter Vertrag ist `offen`. Der Rechtssatz zur früheren Fassung (Dateikopf) hält eine
unbestimmte Dauer mit jährlichem Kündigungsrecht für unzulässig; als harte Bedingung des geltenden Textes rechnet das
Modell das nicht. -/
theorem pachtdauer_unbefristet : pachtdauerGenuegt ⟨2026, 1, 1⟩ none = some offen := by decide

/-! ## Eignung des Pächters (§ 17) -/

/-- Die Voraussetzungen des § 17 Abs 1 und 2 für eine natürliche Person. -/
structure Paechter where
  eigenverantwortlich : Bool
  /-- Zeiträume (erster und letzter Tag), in denen ununterbrochen eine Jahresfischerkarte (oder gleichartige
  Bescheinigung im EU/EWR-Raum) besessen wurde. -/
  karten : List (Datum × Datum)
  /-- Österreicher oder Staatsangehöriger eines EU-Mitgliedstaats, EWR-Vertragsstaats oder gleichgestellt (Abs 1a). -/
  euEwr : Bool
  genehmigung : Bool
  deriving DecidableEq, Repr

/-- Gab es vor dem Tag `tag` einen Zeitraum von mindestens drei Jahren ununterbrochen? Der Wortlaut („waren“, „war“)
verlangt nicht, dass der Zeitraum noch läuft; die heute gültige Karte verlangt lit a. Gezählt wird bis zum Vortag
(Lesart). -/
def dreiJahreUnunterbrochen (zeiten : List (Datum × Datum)) (tag : Datum) : Bool :=
  zeiten.any (fun z => Datum.le (z.1.plusJahre 3).vortag (if Datum.lt z.2 tag then z.2 else tag.vortag))

/-- § 17 Abs 1: lit a (eigenverantwortliche Ausübung), lit b (drei Jahre ununterbrochen), lit c (Staatsangehörigkeit oder
Genehmigung). -/
def geeignet (p : Paechter) (tag : Datum) : Option Bool :=
  abGeltung tag (p.eigenverantwortlich && dreiJahreUnunterbrochen p.karten tag && (p.euEwr || p.genehmigung))

/-- Ein musterhafter Pächter, Karte seit 2. März 2023. -/
def musterPaechter : Paechter := ⟨true, [(⟨2023, 3, 2⟩, ⟨2099, 12, 31⟩)], true, false⟩

theorem paechterEignung_karte :
    geeignet musterPaechter ⟨2026, 3, 2⟩ = some true ∧ geeignet musterPaechter ⟨2026, 3, 1⟩ = some false := by
  decide +kernel

/-- Drei abgeschlossene Jahre von früher genügen, zwei Jahre und 364 Tage nicht. -/
theorem paechterEignung_frueher :
    geeignet { musterPaechter with karten := [(⟨2010, 1, 1⟩, ⟨2012, 12, 31⟩)] } ⟨2026, 3, 2⟩ = some true ∧
    geeignet { musterPaechter with karten := [(⟨2010, 1, 1⟩, ⟨2012, 12, 30⟩), (⟨2025, 1, 1⟩, ⟨2099, 12, 31⟩)] }
      ⟨2026, 3, 2⟩ = some false := by decide +kernel

theorem paechterEignung_herkunft :
    geeignet { musterPaechter with euEwr := false } ⟨2026, 3, 2⟩ = some false ∧
    geeignet { musterPaechter with euEwr := false, genehmigung := true } ⟨2026, 3, 2⟩ = some true ∧
    geeignet { musterPaechter with eigenverantwortlich := false } ⟨2026, 3, 2⟩ = some false := by decide +kernel

/-- § 17 Abs 2 lit a und b: Ist die Genehmigung zu versagen? Ohne eigenverantwortliche Ausübung oder ohne drei Jahre Karte;
lit c (sonstige öffentliche Interessen) ist eine Wertung. `jederStaat` sind die Zeiträume, in denen ununterbrochen eine
Karte oder gleichartige Bescheinigung irgendeines Staates besessen wurde (lit b). Abs 1 lit b verlangt für `geeignet`
trotzdem die Karte eines österreichischen Landes oder eines EU- oder EWR-Staates (`karten`): Die beiden Absätze zählen
verschieden. Vorausgesetzt ist, dass die Person die Genehmigung braucht (Abs 2 Satz 1: weder österreichische noch
EU- oder EWR-Staatsangehörige noch gleichgestellt); für andere sagt die Antwort nichts. -/
def genehmigungZuVersagen (p : Paechter) (jederStaat : List (Datum × Datum)) (tag : Datum)
    (oeffentlicheInteressen : Wertung) : Option Wertung :=
  abGeltung tag
    (if !p.eigenverantwortlich || !dreiJahreUnunterbrochen jederStaat tag then ja else oeffentlicheInteressen)

theorem versagen_faelle :
    genehmigungZuVersagen musterPaechter [(⟨2023, 3, 2⟩, ⟨2099, 12, 31⟩)] ⟨2026, 3, 2⟩ nein = some nein ∧
    genehmigungZuVersagen musterPaechter [(⟨2023, 3, 2⟩, ⟨2099, 12, 31⟩)] ⟨2026, 3, 2⟩ offen = some offen ∧
    genehmigungZuVersagen musterPaechter [(⟨2023, 3, 3⟩, ⟨2099, 12, 31⟩)] ⟨2026, 3, 2⟩ nein = some ja ∧
    genehmigungZuVersagen { musterPaechter with karten := [(⟨2026, 3, 1⟩, ⟨2099, 12, 31⟩)] }
      [(⟨2012, 1, 1⟩, ⟨2015, 12, 31⟩)] ⟨2026, 3, 2⟩ nein = some nein := by decide +kernel

/-- § 17 Abs 4: Prüfung der drei Voraussetzungen für die Verpachtung an einen Verein: Zweck und Sicherung der Pflichten
(lit a), Verwalter nach Abs 1 (lit b), gesetzesgemäße Ausübung nach der Satzung (lit c). Fehlt eine, `nein`. Sonst `offen`:
Die übrigen Erfordernisse des Vertrags (§§ 15 und 16) sind hier nicht geprüft. -/
def vereinspachtPruefung (zweckUmfasstPacht pflichtenGesichert verwalterGeeignet satzungGewaehrleistet : Bool) : Wertung :=
  if zweckUmfasstPacht && pflichtenGesichert && verwalterGeeignet && satzungGewaehrleistet then offen else nein

/-- Die Prüfung sagt `nein`, genau wenn eine Voraussetzung fehlt, und nie `ja`. -/
theorem vereinspacht_gdw (a b c d : Bool) :
    (vereinspachtPruefung a b c d = nein ↔ a = false ∨ b = false ∨ c = false ∨ d = false) ∧
    vereinspachtPruefung a b c d ≠ ja := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide

/-- § 17 Abs 5: Mitpächter: Erfüllt jede Person die Voraussetzungen? Der Pachtvertrag selbst (§§ 15 und 16) ist hier nicht geprüft. -/
def mitpaechterGeeignet (p : List Paechter) (tag : Datum) : Option Bool :=
  abGeltung tag (!p.isEmpty && p.all (fun x => geeignet x tag == some true))

theorem mitpacht_einer_reicht_nicht :
    mitpaechterGeeignet [musterPaechter, musterPaechter] ⟨2026, 3, 2⟩ = some true ∧
    mitpaechterGeeignet [] ⟨2026, 3, 2⟩ = some false ∧
    mitpaechterGeeignet [musterPaechter, { musterPaechter with karten := [(⟨2025, 3, 2⟩, ⟨2099, 12, 31⟩)] }] ⟨2026, 3, 2⟩ = some false := by
  decide +kernel

/-! ## Unterverpachtung und Auflösung (§§ 18, 19) -/

/-- § 18 Abs 1 und 2: Prüfung der drei Bedingungen des Abs 1 und, sinngemäß aus den §§ 15 und 16, von Schriftform, Umfang
(`umfang`, siehe `verpachtungUmfangZulaessig`) und Mindestdauer (`dauer`, siehe `pachtdauerGenuegt`). Ein Verstoß gibt
`nein`, sonst `offen`: Der Inhalt nach § 15 Abs 2 und die Feststellung nach § 15 Abs 3 sind nicht geprüft. Die Anzeige
(§ 15 Abs 3) folgt dem Abschluss und ist nicht gerechnet. -/
def unterverpachtungPruefung (imVertragVorgesehen unterpaechterGeeignet schriftlich : Bool)
    (umfang dauer keinWiderspruch : Wertung) : Wertung :=
  if imVertragVorgesehen && unterpaechterGeeignet && schriftlich then
    Wertung.und offen (Wertung.und umfang (Wertung.und dauer keinWiderspruch))
  else nein

theorem unterpacht_faelle :
    unterverpachtungPruefung true true true ja ja ja = offen ∧ unterverpachtungPruefung false true true ja ja ja = nein ∧
    unterverpachtungPruefung true false true ja ja ja = nein ∧
    unterverpachtungPruefung true true false ja ja ja = nein ∧
    unterverpachtungPruefung true true true ja nein ja = nein ∧
    unterverpachtungPruefung true true true nein ja ja = nein ∧
    unterverpachtungPruefung true true true ja ja offen = offen := by decide

/-- § 19 Abs 1: Muss die Behörde den Vertrag auflösen? Revier verliert seine Eigenschaft (lit a), Pächter erfüllt § 17 nicht
mehr, befolgt trotz wiederholter Aufforderung die Aufsichtsvorschriften nicht oder wurde wiederholt rechtskräftig
bestraft (lit b). -/
def aufloesungPflicht (revierVerloren paechterNichtGeeignet aufsichtTrotzAufforderungVerletzt wiederholtBestraft : Bool) : Bool :=
  revierVerloren || paechterNichtGeeignet || aufsichtTrotzAufforderungVerletzt || wiederholtBestraft

theorem aufloesung_gdw (a b c d : Bool) :
    aufloesungPflicht a b c d = true ↔ a = true ∨ b = true ∨ c = true ∨ d = true := by
  cases a <;> cases b <;> cases c <;> cases d <;> decide

theorem aufloesungPflicht_ohne_grund : aufloesungPflicht false false false false = false := rfl

end AustrianLawLean.KtnFischG.Pacht
