import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Berufsberechtigung, Eintragung und Wiedereintragung (§§ 22, 24, 25, 26, 27 PThG 2024)

Fassung: RIS, geltende Fassung am 25. Dezember 2026. Psychotherapiegesetz 2024 (PThG 2024), BGBl. I Nr. 49/2024, Gesetzesnummer 20012578.
Dokumentnummern: § 22 `NOR40261793`, § 24 `NOR40261795`, § 25 `NOR40261796`, § 26 `NOR40261797`, § 27 `NOR40261798`,
§ 53 `NOR40261824`, § 59 `NOR40261830`, § 67 `NOR40271125`.

Zitate (am 25. Dezember 2026 gegen den RIS-Text gelesen):
* **§ 22 Abs 1 PThG 2024:** „Zur selbständigen Ausübung der Psychotherapie sind ausschließlich Personen berechtigt, die
  1. handlungsfähig in allen Belangen im Hinblick auf die Berufsausübung sind, 2. die zur verlässlichen Einhaltung der Berufspflichten
  erforderliche a) gesundheitliche (somatische und psychische) Eignung und b) Vertrauenswürdigkeit nachgewiesen haben, 3. einen
  Qualifikationsnachweis (§§ 26 oder 27) erbringen, 4. über die für die Berufsausübung der Psychotherapie erforderlichen Kenntnisse
  der deutschen Sprache oder einer Sprache gemäß Europäische Charta der Regional- oder Minderheitensprachen, BGBl. III Nr. 216/2001,
  verfügen, 5. eine Berufshaftpflichtversicherung abgeschlossen haben und 6. in die Berufsliste (Psychotherapie) eingetragen sind.“
* **§ 24 Abs 2 PThG 2024:** „Wird gleichzeitig mit dem Antrag zur Eintragung in die Berufsliste (Psychotherapie) die Nichtausübung des
  Berufs gemeldet, so kann bis zur Meldung des Zeitpunktes der Aufnahme der Berufsausübung auf die Bekanntgabe eines Berufssitzes bzw.
  Arbeitsorts sowie auf den Abschluss einer Berufshaftpflichtversicherung verzichtet werden.“
* **§ 24 Abs 3 PThG 2024:** „Die Zeugnisse dürfen im Zeitpunkt des Antrags zur Eintragung nicht älter als drei Monate sein.“
* **§ 24 Abs 4 PThG 2024:** „des Staates oder der Staaten, in dem bzw. in denen sich die bzw. der Berufsangehörige in den letzten fünf
  Jahren jeweils mehr als sechs Monate aufgehalten hat“, „in der bzw. dem keine Verurteilung aufscheint, die eine verlässliche
  Berufsausübung nicht erwarten lässt“.
* **§ 25 Abs 2 PThG 2024:** „Bei einem Antrag zur Wiedereintragung in die Berufsliste (Psychotherapie) sind ergänzend zu den Nachweisen
  gemäß § 22 Abs. 1 Z 1, 2, 3 und 5 auch Nachweise über den innerhalb des letzten Jahres vor dem Antrag zur Wiedereintragung
  erfolgreich absolvierten Besuch von insgesamt zumindest 30 Fortbildungseinheiten vorzulegen, sofern seit der Streichung aus der
  Berufsliste (Psychotherapie) zumindest ein Jahr verstrichen ist.“
* **§ 25 Abs 3 PThG 2024:** „Wird die Berufsausübung nach einer länger als fünf Jahre dauernden Unterbrechung wieder oder erstmals
  aufgenommen, sind Nachweise über den innerhalb des letzten Jahres vor Aufnahme der Berufsausübung erfolgreich absolvierten Besuch
  von insgesamt zumindest 2,5 ECTS-Anrechnungspunkten des dritten Ausbildungsabschnittes vorzulegen.“

* **§ 53 Abs 1 PThG 2024:** „Die Berechtigung zur Berufsausübung der Psychotherapie ruht aufgrund 1. eines zeitweiligen Verzichts
  der bzw. des Berufsangehörigen oder 2. einer Maßnahme gemäß § 54 Abs. 6 Z 11 oder 12“.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Zeitlicher Geltungsbereich

§ 67 Abs 1: Das Gesetz trat mit 1. Jänner 2025 in Kraft (die §§ 9 bis 19 erst mit 1. Oktober 2026). Die §§ 22, 24, 25 und 27 gelten
seither in der Stammfassung. Die Funktionen mit einem Tag geben vorher `none`. Wer am Tag des Inkrafttretens in der alten
Psychotherapeutenliste stand, ist nach § 59 Abs 1 eingetragen und berechtigt (`Person.altListe`).

## Lesart zur alten Liste

§ 59 Abs 1 befreit von keiner Berufspflicht. Wer aus der alten Liste eingetragen ist, ist „gemäß diesem Bundesgesetz“ berechtigt.
Fehlt eine Voraussetzung des § 22 Abs 1 Z 1, 2, 4 oder 5, ist die Berechtigung nach § 54 Abs 1 bescheidmäßig zu entziehen. Ob sie
bis dahin zur Ausübung berechtigt, sagt das Gesetz nicht ausdrücklich: Das Modell antwortet `offen` (`altliste_ohne_versicherung_offen`).
Ob die Entziehung zu erfolgen hat, rechnet `PsychThG.Pflichten.zuEntziehen`.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 62 und § 25 Abs 2 Satz 2 lassen eine Eintragung ohne Qualifikationsnachweis zu; § 22 Abs 1 Z 3 verlangt für die Berechtigung
  einen Qualifikationsnachweis nach §§ 26 oder 27. Ob so Eingetragene berechtigt sind, lässt das Modell offen (`Person.ohneNachweisEingetragen`).

## Lesarten

* **Drei Monate (§ 24 Abs 3, 4):** Ein Nachweis mit Datum `d` ist am Antragstag `a` sicher nicht älter als drei Monate, wenn `a`
  nicht nach `d` plus drei Kalendermonate liegt (Klemmregel am Monatsende). Fällt dieser Tag auf einen Samstag, Sonntag oder
  Feiertag, ist offen, ob wie bei einer Frist (§ 33 Abs 2 AVG) bis zum nächsten Werktag verschoben wird; danach `nein`.
* **Jahresgrenze (§ 25 Abs 2):** Am Jahrestag selbst lässt das Modell offen, ob „zumindest ein Jahr verstrichen“ ist und ob ein Besuch
  genau ein Jahr vorher noch „innerhalb des letzten Jahres“ liegt.
* **Strafregister (§ 24 Abs 4):** Jeder Staat mit mehr als sechs Monaten Aufenthalt braucht seinen eigenen Nachweis; auf die
  österreichische Strafregisterbescheinigung für Österreich wird nicht verzichtet.

## Rechtsprechung

Abgefragt am 25. Dezember 2026 mit `ris.py judikatur "PThG 2024 §22"`, `§24` und `§25` bei VwGH und OGH: keine Treffer. Zur
Vertrauenswürdigkeit nach der Vorgängerbestimmung (§ 11 Z 4 Psychotherapiegesetz, BGBl. Nr. 361/1990) hat der VwGH ausgesprochen,
dass ein unmittelbarer Zusammenhang mit der beruflichen Tätigkeit nicht bestehen muss (**Analogie**; VwGH Ra 2023/11/0042, 23. 4.
2024, ECLI:AT:VWGH:2024:RA2023110042.L02: »ein unmittelbarer Zusammenhang zwischen einem Fehlverhalten und der beruflichen
Tätigkeit des Betreffenden nicht bestehen muss«). Im Modell bleibt sie eine Wertung.

## Nicht modelliert

* @nicht-modelliert 20012578/p22/abs2: Inhaltliche Gebiete der Ausbildung „in angemessenem Umfang“: ohne Zahl; der Inhalt ist Katalog.
* @nicht-modelliert 20012578/p27/abs1: Anerkennung einer Berufsqualifikation aus EU/EWR/Schweiz nach der Richtlinie 2005/36/EG; die Entsprechung ist Tatsache.
* @nicht-modelliert 20012578/p27/abs2: Gleichstellung der Drittstaatsangehörigen: Aussage über den Personenkreis, hier in `drittland` vorausgesetzt.
* @nicht-modelliert 20012578/p27/abs4: Wann die Bedingung zu stellen ist (wesentliche Unterschiede) und das Wahlrecht: Wertung; die Höchstdauer in `lehrgangZulaessig`.
* @nicht-modelliert 20012578/p27/abs5: Begriff der wesentlichen Unterschiede: Wertung.
* @nicht-modelliert 20012578/p27/abs6: Verhältnismäßigkeit: Wertung.
* @nicht-modelliert 20012578/p67/abs1: Inkrafttreten mit 1. Jänner 2025; als `inkraft` in den Funktionen berücksichtigt.
* @nicht-modelliert 20012578/p67/abs2: Inkrafttreten der §§ 9 bis 19 mit 1. Oktober 2026; in `PsychThG/Ausbildung.lean` berücksichtigt.
* @nicht-modelliert 20012578/p67/abs3: § 58 Abs 4, hier nicht Gegenstand.
* Das Verfahren der Anerkennung (§§ 28 bis 33) steht in `PsychThG.Anerkennung`. Die Liste der Daten (§ 23), die Ruhens- und Entziehungsregeln (§§ 53, 54, siehe
  `PsychThG/Pflichten.lean`) sind hier nicht modelliert: Wer gestrichen ist, ist nicht eingetragen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 22, 24, 25, 27 PThG 2024 | `ohne_eintragung_nein`, `ohne_versicherung_nein`, `altliste_berechtigt`, `altliste_ohne_versicherung_offen`, `wiedereintragung_vor_jahr_ohne_fortbildung`

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Fristende

namespace AustrianLawLean.PsychThG.Eintragung

/-- Inkrafttreten der §§ 22, 24, 25, 27 (§ 67 Abs 1). -/
def inkraft : Datum := ⟨2025, 1, 1⟩

/-- Die Voraussetzungen des § 22 Abs 1 an einer Person. -/
structure Person where
  /-- Z 1. -/
  handlungsfaehig : Bool
  /-- Z 2 lit a, somatisch und psychisch. -/
  eignung : Wertung := .offen
  /-- Z 2 lit b. -/
  vertrauenswuerdig : Wertung := .offen
  /-- Z 3 (§§ 26, 27). -/
  qualifikation : Bool
  /-- Ohne Qualifikationsnachweis eingetragen (§ 62 oder § 25 Abs 2 Satz 2). -/
  ohneNachweisEingetragen : Bool
  /-- Z 4. -/
  sprache : Bool
  /-- Z 5. -/
  versichert : Bool
  /-- Z 6. -/
  eingetragen : Bool
  /-- § 53 Abs 1: Die Berechtigung ruht (zeitweiliger Verzicht oder Maßnahme nach § 54 Abs 6 Z 11 oder 12). -/
  ruht : Bool
  /-- § 59 Abs 1: am 1. Jänner 2025 in der alten Psychotherapeutenliste eingetragen und seither nicht gestrichen. -/
  altListe : Bool

/-- § 22 Abs 1: berechtigt zur selbständigen Ausübung. `none` vor dem Inkrafttreten. Ein feststehender Mangel schlägt offene
    Wertungen. § 59 Abs 1 lässt die Personen der alten Liste ohne neuen Qualifikationsnachweis und ohne neue Eintragung
    berechtigt sein („gemäß diesem Bundesgesetz“). Sind Handlungsfähigkeit, Sprachkenntnisse und Versicherung da und steht weder
    Eignung noch Vertrauenswürdigkeit entgegen, ist das Ergebnis `ja`; sonst `offen` (§ 54 Abs 1: zu entziehen, Lesart im Kopf).
    Ruht die Berechtigung (§ 53 Abs 1), ist das Ergebnis „nein“. Entzogene sind gestrichen (§ 54, `eingetragen`, `altListe`).
    @key 20012578/p22/abs1
    @key 20012578/p53/abs1
    @key 20012578/p59/abs1 -/
def berechtigt (p : Person) (tag : Datum) : Option Wertung :=
  if Datum.lt tag inkraft then none
  else if p.ruht then some .nein
  else if p.altListe then
    some (if p.handlungsfaehig && p.sprache && p.versichert && p.eignung != .nein && p.vertrauenswuerdig != .nein then .ja
      else .offen)
  else some <|
    Wertung.und (Wertung.ofBool (p.handlungsfaehig && p.sprache && p.versichert && p.eingetragen))
      (Wertung.und (if p.qualifikation then .ja else if p.ohneNachweisEingetragen then .offen else .nein)
        (Wertung.und p.eignung p.vertrauenswuerdig))

/-- Qualifikationsnachweis (§ 22 Abs 1 Z 3): im Inland das Abschlusszertifikat der Approbationsprüfung (§ 26), sonst eine
    Anerkennung nach § 27.
    @key 20012578/p26 -/
def qualifikationsnachweis (abschlusszertifikatApprobation anerkanntNach27 : Bool) : Bool :=
  abschlusszertifikatApprobation || anerkanntNach27

/-! ## Antrag auf Eintragung (§ 24) -/

/-- Wer das psychische Zeugnis ausstellt (§ 24 Abs 3 Satz 2). -/
inductive Aussteller where
  | allgemeinmedizin
  | facharztPsychiatrie
  | klinischePsychologie
  | psychotherapie
  | andere
  deriving DecidableEq

/-- Somatisches Zeugnis: nur von einer Ärztin oder einem Arzt für Allgemeinmedizin (§ 24 Abs 3 Satz 1).
    @key 20012578/p24/abs3/satz1 -/
def somatischZulaessig (a : Aussteller) : Bool := a == .allgemeinmedizin

/-- Psychisches Zeugnis: Fachärztin oder Facharzt für Psychiatrie und Psychotherapeutische Medizin, Klinische Psychologie oder
    Psychotherapie (§ 24 Abs 3 Satz 2).
    @key 20012578/p24/abs3/satz2 -/
def psychischZulaessig (a : Aussteller) : Bool :=
  a == .facharztPsychiatrie || a == .klinischePsychologie || a == .psychotherapie

/-- § 24 Abs 3 Satz 3, Abs 4 Satz 2: nicht älter als drei Monate im Zeitpunkt des Antrags (Lesart im Kopf: `offen`, wenn nur
    die Verschiebung eines freien letzten Tages den Antrag noch erfasst). Ein Nachweis mit Datum nach dem Antragstag ist eine
    unmögliche Eingabe: `offen`.
    @key 20012578/p24/abs3/satz3
    @key 20012578/p24/abs4/satz2 -/
def nichtAelterAlsDreiMonate (nachweisTag antragTag : Datum) : Wertung :=
  if Datum.lt antragTag nachweisTag then .offen
  else rechtzeitigMitOderOhneVerschiebung (nachweisTag.plusMonate 3) antragTag

/-- Dauer eines Aufenthalts in den letzten fünf Jahren: volle Monate und Resttage. -/
structure Aufenthalt where
  monate : Nat
  resttage : Nat
  /-- Es liegt ein Strafregisternachweis dieses Staates vor. -/
  nachweis : Bool

/-- „jeweils mehr als sechs Monate“ (§ 24 Abs 4 Satz 1). -/
def mehrAlsSechsMonate (a : Aufenthalt) : Bool := a.monate > 6 || (a.monate == 6 && a.resttage > 0)

/-- § 24 Abs 4 Satz 1: Zumindest eine Bescheinigung ist vorgelegt, und von jedem Staat mit mehr als sechs Monaten Aufenthalt liegt ein Nachweis vor.
    Die Liste führt auch Österreich mit der Strafregisterbescheinigung.
    @key 20012578/p24/abs4/satz1 -/
def nachweiseVollstaendig (l : List Aufenthalt) : Bool :=
  l.any (fun a => a.nachweis) && l.all (fun a => !mehrAlsSechsMonate a || a.nachweis)

/-- § 24 Abs 4 Satz 1 und 3: vollständige Nachweise, keine hindernde Verurteilung, Vorkommnisse der Fachausbildung einbezogen.
    Ob eine Verurteilung eine verlässliche Ausübung nicht erwarten lässt, ist Wertung; feststeht „nein“ bei fehlendem Nachweis.
    @key 20012578/p24/abs4/satz3 -/
def vertrauensnachweis (l : List Aufenthalt) (ohneHinderndeVerurteilung ohneHinderndeVorkommnisse : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool (nachweiseVollstaendig l)) (Wertung.und ohneHinderndeVerurteilung ohneHinderndeVorkommnisse)

/-- Sprachkenntnisse (§ 24 Abs 5): Zertifikat B2, aus den Unterlagen erkennbar, oder eine der vier Ausnahmen. -/
structure Sprachlage where
  zertifikatB2 : Bool
  ausUnterlagen : Bool
  psychotherapieAusbildungInSprache : Bool
  hochschulstudiumInSprache : Bool
  absolviertesStudiumInSprache : Bool
  maturaInSprache : Bool

/-- § 24 Abs 5: Mit Zertifikat oder aus den Unterlagen ist der Nachweis erbracht. Bei den vier Ausnahmen „kann“ er entfallen
    (Ermessen: offen), sonst fehlt er.
    @key 20012578/p24/abs5 -/
def sprachnachweis (s : Sprachlage) : Wertung :=
  if s.zertifikatB2 || s.ausUnterlagen then .ja
  else if s.psychotherapieAusbildungInSprache || s.hochschulstudiumInSprache || s.absolviertesStudiumInSprache ||
      s.maturaInSprache then .offen
  else .nein

/-- Berufssitz und Versicherung bei der Eintragung. -/
structure Ausstattung where
  berufssitzAngegeben : Bool
  versichert : Bool
  nichtausuebungGemeldet : Bool

/-- § 24 Abs 2: Sind Berufssitz und Versicherung da, ist es `ja`. Fehlt etwas und wurde die Nichtausübung gemeldet, „kann“ darauf
    verzichtet werden (Ermessen: `offen`), sonst `nein`.
    @key 20012578/p24/abs2/satz2 -/
def ausstattungGenuegt (a : Ausstattung) : Wertung :=
  if a.berufssitzAngegeben && a.versichert then .ja
  else if a.nichtausuebungGemeldet then .offen
  else .nein

/-! ## Wiedereintragung und Wiederaufnahme (§ 25) -/

/-- Ein Besuch einer Fortbildung: Tag und Einheiten. -/
structure Besuch where
  tag : Datum
  einheiten : Nat

/-- Einheiten, die sicher im letzten Jahr vor `stichtag` liegen (Tag nach dem Jahrestag bis zum Vortag). -/
def einheitenSicher (l : List Besuch) (stichtag : Datum) : Nat :=
  (l.filter (fun b => Datum.lt stichtag (b.tag.plusJahre 1) && Datum.lt b.tag stichtag)).foldl (fun s b => s + b.einheiten) 0

/-- Dazu die Einheiten genau am Jahrestag (offen, ob sie zählen). -/
def einheitenMitJahrestag (l : List Besuch) (stichtag : Datum) : Nat :=
  (l.filter (fun b => Datum.le stichtag (b.tag.plusJahre 1) && Datum.lt b.tag stichtag)).foldl (fun s b => s + b.einheiten) 0

/-- § 25 Abs 2 Satz 1: genügen die 30 Fortbildungseinheiten? Liegt seit der Streichung weniger als ein Jahr, wird nichts
    verlangt; am Jahrestag bleibt die Pflicht offen. `none` vor dem Inkrafttreten.
    @key 20012578/p25/abs2/satz1 -/
def fortbildungFuerWiedereintragung (streichung antrag : Datum) (l : List Besuch) : Option Wertung :=
  if Datum.lt antrag inkraft then none
  else if Datum.lt antrag (streichung.plusJahre 1) then some .ja
  else
    let genug : Wertung :=
      if einheitenSicher l antrag ≥ 30 then .ja
      else if einheitenMitJahrestag l antrag ≥ 30 then .offen
      else .nein
    if antrag = streichung.plusJahre 1 then some (if genug = .ja then .ja else .offen)
    else some genug

/-- § 25 Abs 2: Nachzuweisen sind § 22 Abs 1 Z 1, 2, 3 und 5 (nicht die Sprachkenntnisse der Z 4) und die Fortbildung.
    Satz 2: Statt des Qualifikationsnachweises genügen die Ausbildungsnachweise nach dem alten § 17 Abs 2. Fehlt die
    Versicherung und ist die Nichtausübung gemeldet, bleibt offen, ob § 24 Abs 2 auch hier den Verzicht zulässt.
    `sperreNach54Abs11`: Die fünfjährige Sperre nach einer Entziehung mangels Vertrauenswürdigkeit läuft noch (oder die
    Aufarbeitung ist nicht nachgewiesen; `PsychThG.Pflichten.wiedereintragungNach54Abs11`): `nein`.
    @key 20012578/p25/abs2/satz2 -/
def wiedereintragung (p : Person) (altAusbildungsnachweise nichtausuebungGemeldet sperreNach54Abs11 : Bool)
    (streichung antrag : Datum) (l : List Besuch) : Option Wertung :=
  (fortbildungFuerWiedereintragung streichung antrag l).map fun f =>
    Wertung.und (Wertung.ofBool (!sperreNach54Abs11 && p.handlungsfaehig && (p.qualifikation || altAusbildungsnachweise)))
      (Wertung.und (if p.versichert then .ja else if nichtausuebungGemeldet then .offen else .nein)
        (Wertung.und (Wertung.und p.eignung p.vertrauenswuerdig) f))

/-- § 25 Abs 3: Das Ergebnis „ja“ heißt: kein weiterer Nachweis nach dieser Bestimmung. Ist die Unterbrechung länger als fünf Jahre, braucht es innerhalb des letzten Jahres vor Aufnahme 2,5 ECTS
    (in Zehnteln: 25). Unter fünf Jahren wird nichts verlangt. Am Jahrestag des Besuchs bleibt es offen. `none` vor dem
    Inkrafttreten. Für diese Funktion stehen in `Besuch.einheiten` Zehntel-ECTS statt Fortbildungseinheiten.
    @key 20012578/p25/abs3 -/
def wiederaufnahme (beginnUnterbrechung aufnahme : Datum) (l : List Besuch) : Option Wertung :=
  if Datum.lt aufnahme inkraft then none
  else if Datum.le aufnahme (beginnUnterbrechung.plusJahre 5) then some .ja
  else if einheitenSicher l aufnahme ≥ 25 then some .ja
  else if einheitenMitJahrestag l aufnahme ≥ 25 then some .offen
  else some .nein

/-- Ausgang des Verfahrens nach § 25 Abs 1. -/
inductive Bescheid where
  | eintragen
  | versagen
  | offen
  deriving DecidableEq

/-- § 25 Abs 1: Wer die Voraussetzungen erfüllt, ist einzutragen; wer nicht, dem ist die Eintragung bescheidmäßig zu versagen.
    Ein offenes Ergebnis lässt die Entscheidung offen.
    @key 20012578/p25/abs1 -/
def bescheid (voraussetzungen : Wertung) : Bescheid :=
  match voraussetzungen with
  | .ja => .eintragen
  | .nein => .versagen
  | .offen => .offen

/-! ## Anerkennung aus dem Ausland (§ 27) -/

/-- § 27 Abs 3: Drittlanddiplom gleichgestellt, wenn die Person in einem EU-, EWR-Staat oder der Schweiz zur Ausübung berechtigt ist
    (Z 1) und dort bescheinigt drei Jahre den Beruf ausgeübt hat (Z 2); gerechnet in vollen Monaten.
    @key 20012578/p27/abs3 -/
def drittland (berechtigtImEwr : Bool) (bescheinigteMonate : Nat) : Bool := berechtigtImEwr && bescheinigteMonate ≥ 36

/-- § 27 Abs 4: Die Bedingung ist ein Anpassungslehrgang von höchstens drei Jahren oder eine Eignungsprüfung; die Wahl steht der
    Antragstellerin bei Niveau nach Art 11 lit c, d oder e zu.
    Hier nur die Höchstdauer: `true` heißt nicht, dass der Lehrgang zulässig ist, sondern dass die Höchstdauer eingehalten ist.
    Wann die Bedingung zu stellen ist (wesentliche Unterschiede), ist Wertung. -/
def lehrgangZulaessig (monate : Nat) : Bool := monate ≤ 36

/-- § 27 Abs 7: Aus einem Staat ohne Reglementierung zählt der Nachweis, wenn die Ausbildung reglementiert war oder der Beruf in den
    letzten zehn Jahren ein Jahr vollzeitlich (oder entsprechend in Teilzeit) ausgeübt wurde.
    @key 20012578/p27/abs7 -/
def nichtReglementiert (reglementierteAusbildung : Bool) (vollzeitMonateInZehnJahren : Nat) : Bool :=
  reglementierteAusbildung || vollzeitMonateInZehnJahren ≥ 12

/-! ## Sätze -/

/-- Ohne Eintragung ist niemand berechtigt, der nicht schon in der alten Liste stand (§ 22 Abs 1 Z 6).
    @key 20012578/p22/abs1 -/
theorem ohne_eintragung_nein (p : Person) (tag : Datum) (h : p.eingetragen = false) (ha : p.altListe = false)
    (ht : Datum.lt tag inkraft = false) : berechtigt p tag = some .nein := by
  cases hr : p.ruht <;> simp [berechtigt, ht, ha, h, hr, Wertung.ofBool, Wertung.und]

/-- Ohne Versicherung auch dann nicht, wenn Eignung und Vertrauenswürdigkeit offen sind (§ 22 Abs 1 Z 5). -/
theorem ohne_versicherung_nein (p : Person) (tag : Datum) (h : p.versichert = false) (ha : p.altListe = false)
    (ht : Datum.lt tag inkraft = false) : berechtigt p tag = some .nein := by
  cases hr : p.ruht <;> simp [berechtigt, ht, ha, h, hr, Wertung.ofBool, Wertung.und]

/-- Ruht die Berechtigung, hilft auch die alte Liste nicht (§ 53 Abs 1). -/
theorem ruhen_nein (p : Person) (tag : Datum) (h : p.ruht = true) (ht : Datum.lt tag inkraft = false) :
    berechtigt p tag = some .nein := by
  simp [berechtigt, ht, h]

/-- Wer in der alten Liste stand, handlungsfähig, versichert und der Sprache mächtig ist und gegen wen weder Eignung noch
    Vertrauenswürdigkeit spricht, ist ab Inkrafttreten berechtigt (§ 59 Abs 1). -/
theorem altliste_berechtigt (p : Person) (tag : Datum) (h : p.altListe = true) (hr : p.ruht = false)
    (hh : p.handlungsfaehig = true) (hs : p.sprache = true) (hv : p.versichert = true) (he : p.eignung ≠ .nein)
    (hw : p.vertrauenswuerdig ≠ .nein) (ht : Datum.lt tag inkraft = false) : berechtigt p tag = some .ja := by
  simp [berechtigt, ht, h, hr, hh, hs, hv, he, hw]

/-- Ohne Versicherung ist bei der alten Liste offen, ob bis zur Entziehung (§ 54 Abs 1) ausgeübt werden darf (§ 59 Abs 1). -/
theorem altliste_ohne_versicherung_offen (p : Person) (tag : Datum) (h : p.altListe = true) (hr : p.ruht = false)
    (hv : p.versichert = false) (ht : Datum.lt tag inkraft = false) : berechtigt p tag = some .offen := by
  simp [berechtigt, ht, h, hr, hv]

/-- Vor dem Inkrafttreten gibt das Modell keine Antwort. -/
theorem vor_inkrafttreten_keine_antwort (p : Person) : berechtigt p ⟨2024, 12, 31⟩ = none := by
  have h : Datum.lt ⟨2024, 12, 31⟩ inkraft = true := by decide
  simp [berechtigt, h]

/-- Eine Verurteilung, die eine verlässliche Ausübung sicher nicht erwarten lässt, schlägt alles Offene. -/
theorem hindernde_verurteilung_nein (l : List Aufenthalt) (v : Wertung) : vertrauensnachweis l .nein v = .nein := by
  cases h : nachweiseVollstaendig l <;> cases v <;> simp [vertrauensnachweis, h, Wertung.ofBool, Wertung.und]

/-- Vor dem Ablauf eines Jahres seit der Streichung wird keine Fortbildung verlangt. -/
theorem wiedereintragung_vor_jahr_ohne_fortbildung (streichung antrag : Datum) (l : List Besuch)
    (h0 : Datum.lt antrag inkraft = false) (h : Datum.lt antrag (streichung.plusJahre 1) = true) :
    fortbildungFuerWiedereintragung streichung antrag l = some .ja := by
  simp [fortbildungFuerWiedereintragung, h0, h]

/-- Ausgewiesen (entfaltet die Definition): Bei der Wiedereintragung verlangt § 25 Abs 2 keinen neuen Sprachnachweis (Lesart); die
    Berechtigung setzt die Kenntnisse weiter voraus (`berechtigt`). -/
theorem sprache_unerheblich (p : Person) (a n g : Bool) (s t : Datum) (l : List Besuch) :
    wiedereintragung { p with sprache := false } a n g s t l = wiedereintragung { p with sprache := true } a n g s t l := rfl

/-- Unterbrechung bis einschließlich fünf Jahre verlangt nichts. -/
theorem fuenf_jahre_nichts (b a : Datum) (l : List Besuch) (h0 : Datum.lt a inkraft = false)
    (h : Datum.le a (b.plusJahre 5) = true) : wiederaufnahme b a l = some .ja := by
  simp [wiederaufnahme, h0, h]

/-! ## Beispiele -/

/-- Muster: alle Voraussetzungen erfüllt. -/
def musterPerson : Person :=
  { handlungsfaehig := true, eignung := .ja, vertrauenswuerdig := .ja, qualifikation := true, sprache := true,
    versichert := true, eingetragen := true, ohneNachweisEingetragen := false, ruht := false, altListe := false }

example : berechtigt musterPerson ⟨2026, 10, 1⟩ = some .ja := by decide
example : berechtigt { musterPerson with vertrauenswuerdig := .offen } ⟨2026, 10, 1⟩ = some .offen := by decide
example : berechtigt { musterPerson with qualifikation := false, ohneNachweisEingetragen := true } ⟨2031, 1, 1⟩ = some .offen := by
  decide
example : berechtigt { musterPerson with qualifikation := false } ⟨2031, 1, 1⟩ = some .nein := by decide
example : berechtigt { musterPerson with eingetragen := false } ⟨2026, 10, 1⟩ = some .nein :=
  ohne_eintragung_nein _ _ rfl rfl (by decide)
example : berechtigt { musterPerson with versichert := false, eignung := .offen } ⟨2026, 10, 1⟩ = some .nein :=
  ohne_versicherung_nein _ _ rfl rfl (by decide)
example : berechtigt { musterPerson with altListe := true, eingetragen := false } ⟨2025, 1, 1⟩ = some .ja :=
  altliste_berechtigt _ _ rfl rfl rfl rfl rfl (by decide) (by decide) (by decide)
example : berechtigt { musterPerson with altListe := true, versichert := false } ⟨2026, 11, 2⟩ = some .offen :=
  altliste_ohne_versicherung_offen _ _ rfl rfl rfl (by decide)
example : berechtigt { musterPerson with altListe := true, handlungsfaehig := false } ⟨2026, 11, 2⟩ = some .offen := by decide
example : berechtigt { musterPerson with altListe := true, sprache := false } ⟨2026, 11, 2⟩ = some .offen := by decide
example : berechtigt { musterPerson with altListe := true, eignung := .nein } ⟨2026, 11, 2⟩ = some .offen := by decide
example : berechtigt { musterPerson with altListe := true, vertrauenswuerdig := .nein } ⟨2026, 11, 2⟩ = some .offen := by decide
example : berechtigt { musterPerson with altListe := true, eignung := .offen, qualifikation := false } ⟨2026, 11, 2⟩ = some .ja := by
  decide
example : berechtigt { musterPerson with ruht := true, altListe := true } ⟨2026, 1, 1⟩ = some .nein :=
  ruhen_nein _ _ rfl (by decide)
example : berechtigt musterPerson ⟨2024, 12, 31⟩ = none := vor_inkrafttreten_keine_antwort _
example : qualifikationsnachweis true false = true ∧ qualifikationsnachweis false true = true ∧
    qualifikationsnachweis false false = false := by decide
example : somatischZulaessig .allgemeinmedizin = true ∧ somatischZulaessig .facharztPsychiatrie = false := by decide
example : psychischZulaessig .klinischePsychologie = true ∧ psychischZulaessig .allgemeinmedizin = false := by decide
-- Drei Monate: der 1. Jänner 2027 ist ein Feiertag (Freitag); bis Montag, 4. Jänner, ist es offen.
example : nichtAelterAlsDreiMonate ⟨2026, 10, 1⟩ ⟨2027, 1, 1⟩ = .ja ∧
    nichtAelterAlsDreiMonate ⟨2026, 10, 1⟩ ⟨2027, 1, 4⟩ = .offen ∧
    nichtAelterAlsDreiMonate ⟨2026, 10, 1⟩ ⟨2027, 1, 5⟩ = .nein := by decide +kernel
example : nichtAelterAlsDreiMonate ⟨2026, 10, 1⟩ ⟨2026, 9, 1⟩ = .offen ∧
    nichtAelterAlsDreiMonate ⟨2026, 10, 1⟩ ⟨2026, 10, 1⟩ = .ja := by decide +kernel
-- Monatsende: 30. November plus drei Monate ist der 28. Februar 2027, ein Sonntag.
example : nichtAelterAlsDreiMonate ⟨2026, 11, 30⟩ ⟨2027, 2, 28⟩ = .ja ∧
    nichtAelterAlsDreiMonate ⟨2026, 11, 30⟩ ⟨2027, 3, 1⟩ = .offen ∧
    nichtAelterAlsDreiMonate ⟨2026, 11, 30⟩ ⟨2027, 3, 2⟩ = .nein := by decide +kernel
example : mehrAlsSechsMonate ⟨6, 0, false⟩ = false ∧ mehrAlsSechsMonate ⟨6, 1, false⟩ = true ∧
    mehrAlsSechsMonate ⟨7, 0, false⟩ = true := by decide
example : nachweiseVollstaendig [⟨6, 0, false⟩, ⟨40, 0, true⟩] = true ∧ nachweiseVollstaendig [⟨6, 1, false⟩, ⟨40, 0, true⟩] = false ∧
    nachweiseVollstaendig [] = false ∧ nachweiseVollstaendig [⟨3, 0, false⟩] = false := by decide
example : vertrauensnachweis [⟨60, 0, true⟩] .ja .ja = .ja ∧ vertrauensnachweis [⟨60, 0, true⟩] .offen .ja = .offen ∧
    vertrauensnachweis [⟨60, 0, false⟩] .offen .ja = .nein := by decide
example : sprachnachweis ⟨true, false, false, false, false, false⟩ = .ja ∧
    sprachnachweis ⟨false, false, false, false, false, true⟩ = .offen ∧
    sprachnachweis ⟨false, false, false, false, false, false⟩ = .nein := by decide
example : ausstattungGenuegt ⟨true, true, false⟩ = .ja ∧ ausstattungGenuegt ⟨false, false, true⟩ = .offen ∧
    ausstattungGenuegt ⟨true, false, false⟩ = .nein := by decide
-- Fortbildung zur Wiedereintragung: Streichung am 1. 3. 2025, Antrag am 1. 6. 2026.
example : fortbildungFuerWiedereintragung ⟨2025, 3, 1⟩ ⟨2026, 6, 1⟩ [⟨⟨2025, 9, 1⟩, 30⟩] = some .ja := by decide
example : fortbildungFuerWiedereintragung ⟨2025, 3, 1⟩ ⟨2026, 6, 1⟩ [⟨⟨2025, 9, 1⟩, 29⟩] = some .nein := by decide
example : fortbildungFuerWiedereintragung ⟨2025, 3, 1⟩ ⟨2026, 6, 1⟩ [⟨⟨2025, 6, 1⟩, 30⟩] = some .offen := by decide
example : fortbildungFuerWiedereintragung ⟨2025, 3, 1⟩ ⟨2026, 6, 1⟩ [⟨⟨2025, 5, 31⟩, 30⟩] = some .nein := by decide
example : fortbildungFuerWiedereintragung ⟨2025, 3, 1⟩ ⟨2026, 2, 28⟩ [] = some .ja :=
  wiedereintragung_vor_jahr_ohne_fortbildung _ _ _ (by decide) (by decide)
example : fortbildungFuerWiedereintragung ⟨2025, 3, 1⟩ ⟨2026, 3, 1⟩ [] = some .offen := by decide
example : fortbildungFuerWiedereintragung ⟨2025, 3, 1⟩ ⟨2026, 3, 2⟩ [] = some .nein := by decide
example : fortbildungFuerWiedereintragung ⟨2023, 3, 1⟩ ⟨2024, 12, 31⟩ [] = none := by decide
example : wiedereintragung { musterPerson with qualifikation := false, sprache := false } true false false ⟨2025, 3, 1⟩ ⟨2026, 2, 1⟩ [] =
    some .ja := by decide
example : wiedereintragung musterPerson false false true ⟨2025, 3, 1⟩ ⟨2026, 2, 1⟩ [] = some .nein := by decide
example : wiedereintragung { musterPerson with eignung := .nein } false false false ⟨2025, 3, 1⟩ ⟨2026, 2, 1⟩ [] = some .nein := by decide
example : wiedereintragung musterPerson false false false ⟨2025, 3, 1⟩ ⟨2026, 6, 1⟩ [] = some .nein := by decide
example : wiedereintragung { musterPerson with versichert := false } false true false ⟨2025, 3, 1⟩ ⟨2026, 2, 1⟩ [] = some .offen ∧
    wiedereintragung { musterPerson with versichert := false } false false false ⟨2025, 3, 1⟩ ⟨2026, 2, 1⟩ [] = some .nein := by decide
-- Wiederaufnahme nach Unterbrechung seit 1. 6. 2021.
example : wiederaufnahme ⟨2021, 6, 1⟩ ⟨2026, 6, 1⟩ [] = some .ja := fuenf_jahre_nichts _ _ _ (by decide) (by decide)
example : wiederaufnahme ⟨2021, 6, 1⟩ ⟨2026, 6, 2⟩ [] = some .nein := by decide
example : wiederaufnahme ⟨2021, 6, 1⟩ ⟨2026, 6, 2⟩ [⟨⟨2026, 1, 1⟩, 25⟩] = some .ja := by decide
example : wiederaufnahme ⟨2021, 6, 1⟩ ⟨2026, 6, 2⟩ [⟨⟨2026, 1, 1⟩, 24⟩] = some .nein := by decide
example : wiederaufnahme ⟨2021, 6, 1⟩ ⟨2026, 6, 2⟩ [⟨⟨2025, 6, 2⟩, 25⟩] = some .offen := by decide
example : bescheid .ja = .eintragen ∧ bescheid .nein = .versagen ∧ bescheid .offen = .offen := by decide
example : drittland true 36 = true ∧ drittland true 35 = false ∧ drittland false 120 = false := by decide
example : lehrgangZulaessig 36 = true ∧ lehrgangZulaessig 37 = false := by decide
example : nichtReglementiert false 12 = true ∧ nichtReglementiert false 11 = false ∧ nichtReglementiert true 0 = true := by decide
example : vertrauensnachweis [] .nein .ja = .nein := hindernde_verurteilung_nein _ _

end AustrianLawLean.PsychThG.Eintragung
