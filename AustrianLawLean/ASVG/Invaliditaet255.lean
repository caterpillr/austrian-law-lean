import AustrianLawLean.Grundlagen.Vollendung
import AustrianLawLean.Grundlagen.Wertung

/-!
# Begriff der Invalidität (§§ 255 und 255a ASVG)

Fassung: RIS, geltende Fassung vom 29. Dezember 2026, CC BY 4.0, ASVG (Gesetzesnummer `10008147`): § 255 (`NOR40178781`), § 255a (`NOR40190816`), § 666 (`NOR40137778`);
§ 255 gilt in dieser Fassung seit 1. Jänner 2016. Das Modell antwortet für Stichtage ab 1. Jänner 2016, davor `offen` (ältere Fassungen nicht
modelliert). Für Angestellte gilt § 273 (Berufsunfähigkeit), hier nicht modelliert.

Zitate:
* **§ 255 Abs 1 ASVG:** „gilt er als invalid, wenn seine Arbeitsfähigkeit infolge seines körperlichen oder geistigen Zustandes auf weniger
  als die Hälfte derjenigen eines körperlich und geistig gesunden Versicherten von ähnlicher Ausbildung und gleichwertigen Kenntnissen und
  Fähigkeiten in jedem dieser Berufe herabgesunken ist.“
* **§ 255 Abs 2 ASVG:** „wenn innerhalb der letzten 15 Jahre vor dem Stichtag (§ 223 Abs. 2) in zumindest 90 Pflichtversicherungsmonaten
  eine Erwerbstätigkeit nach Abs. 1 oder als Angestellte/r ausgeübt wurde.“ „so muss zumindest in der Hälfte der Kalendermonate,
  jedenfalls aber für zwölf Pflichtversicherungsmonate, eine Erwerbstätigkeit nach Abs. 1 oder als Angestellte/r vorliegen.“
* **§ 255 Abs 2a ASVG:** „jedenfalls aber der Beginn einer Erwerbstätigkeit nach Abs. 1 oder als Angestellte/r.“
* **§ 255 Abs 3 ASVG:** „wenigstens die Hälfte des Entgeltes zu erwerben, das ein körperlich und geistig gesunder Versicherter regelmäßig
  durch eine solche Tätigkeit zu erzielen pflegt.“
* **§ 255 Abs 3a ASVG:** „das 50. Lebensjahr vollendet hat,“ „mindestens zwölf Monate unmittelbar vor dem Stichtag (§ 223 Abs. 2) als
  arbeitslos im Sinne des § 12 AlVG gemeldet war,“ „mindestens 360 Versicherungsmonate, davon mindestens 240 Beitragsmonate der
  Pflichtversicherung auf Grund einer Erwerbstätigkeit, erworben hat“
* **§ 255 Abs 3b ASVG:** „Tätigkeiten gelten auch dann als vorwiegend in sitzender Haltung ausgeübt, wenn sie durch zwischenzeitliche
  Haltungswechsel unterbrochen werden.“
* **§ 255 Abs 4 ASVG:** „einer Tätigkeit, die er (sie) in den letzten 180 Kalendermonaten vor dem Stichtag mindestens 120 Kalendermonate
  hindurch ausgeübt hat, nachzugehen.“ „so sind diese im Höchstausmaß von 24 Monaten auf die im ersten Satz genannten 120
  Kalendermonate anzurechnen.“
* **§ 255 Abs 7 ASVG:** „dennoch aber mindestens 120 Beitragsmonate der Pflichtversicherung auf Grund einer Erwerbstätigkeit nach diesem
  oder einem anderen Bundesgesetz erworben hat.“
* **§ 666 Abs 4 ASVG** (zu § 255 Abs 4): Für Stichtage nach dem 31. Dezember 2012 gilt ‚an die Stelle des vollendeten 60. Lebensjahres‘
  2013 und 2014 das 58., 2015 und 2016 das 59. (sinngemäße Wiedergabe).

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

OGH (Justiz) abgefragt am 29. Dezember 2026 (‚ASVG §255 Abs1‘: 49 Treffer, ‚Abs2‘: 57, ‚Abs3‘: 47, ‚Abs4‘: 41, ‚Abs3a‘: 6, ‚Abs7‘: 9;
je die ersten zehn gelesen). VwGH und VfGH nicht abgefragt.
* **OGH RS0084497** (`ECLI:AT:OGH0002:1989:RS0084497`): »Der Berufsschutz geht nicht verloren, wenn in den letzten fünfzehn Jahren vor dem Stichtag in der Praxis nur mehr Teiltätigkeiten des erlernten Berufes ausgeübt werden, soferne diese quantitativ und qualitativ nicht ganz unbedeutend waren« (ergangen zum früheren Zeitraum; Einordnung als Teiltätigkeit ist Wertung).
* **OGH RS0129026** (`ECLI:AT:OGH0002:2013:RS0129026`): »Für die Erlangung des Berufsschutzes nach § 255 Abs 1 und 2 ASVG sind nur qualifizierte Tätigkeiten als gelernte oder angelernte Arbeiter sowie Angestelltentätigkeiten zu berücksichtigen« (selbständige Zeiten zählen nicht).
* **OGH RS0127798** (`ECLI:AT:OGH0002:2012:RS0127798`): »Die Hälfteregelung des § 255 Abs 2 Satz 3 ASVG, nach der eine versicherte Person Berufsschutz auch bei Nichterreichen des 15-jährigen Rahmenzeitraums erlangen kann, ist dann nicht anzuwenden, wenn diese Versicherte trotz ihres erstmaligen Eintritts in das Berufsleben mehr als 15 Jahre vor dem Stichtag aufgrund einer erst späten Ablegung einer Lehrabschlussprüfung«
* **OGH RS0134372** (`ECLI:AT:OGH0002:2023:RS0134372`): »Im Anwendungsbereich des § 255 Abs 4 ASVG können Beitragsmonate der freiwilligen Versicherung (hier: der Selbstversicherung gemäß § 19a ASVG), die nicht die Pflichtversicherung nach dem ASVG begründen, nicht als Monate gewertet werden«
* **OGH RS0119740** (`ECLI:AT:OGH0002:2005:RS0119740`): »Für die Erfüllung des im § 255 Abs 4 ASVG vorgesehenen Tätigkeitszeitraumes von mindestens 120 Kalendermonaten in den letzten 180 Kalendermonaten vor dem Stichtag sind auch gleichartige, nach dem GSVG versicherte selbständige Tätigkeiten zu berücksichtigen.«
* **OGH RS0127738** (`ECLI:AT:OGH0002:2012:RS0127738`): »nur ein solcher Bezug von Krankengeld (durch maximal 24 Monate) angerechnet werden, der einer entsprechenden „Erwerbstätigkeit“ zuzuordnen ist« (zu § 255 Abs 4 Z 2).
* **OGH RS0127974** (`ECLI:AT:OGH0002:2012:RS0127974`): »Faktische Arbeitslosigkeit und ein Jahr dauernder Bezug von Krankengeld können das zwingende Erfordernis einer Arbeitslosmeldung iSd § 12 AlVG (§ 255 Abs 3a Z 2 ASVG) nicht ersetzen.«
* **OGH RS0120385** (`ECLI:AT:OGH0002:2005:RS0120385`): »Ein Anspruch auf Invaliditätspension gemäß § 255 Abs 7 ASVG hat eine (weitere) Verschlechterung des Gesundheitszustandes des Versicherten seit Eintritt in das Erwerbsleben nicht zur Voraussetzung.«
* **OGH RS0126271** (`ECLI:AT:OGH0002:2010:RS0126271`): »Zeiten, die früher als Ersatzzeiten qualifiziert wurden und seit dem Inkrafttreten des APG der Teilversicherung nach § 8 Abs 1 Z 2 lit a bis g ASVG unterliegen, sind bei der Ermittlung der für einen Anspruch nach § 255 Abs 7 ASVG erforderlichen 120 Beitragsmonate der Pflichtversicherung nicht zu berücksichtigen.«
* **OGH RS0125929** (`ECLI:AT:OGH0002:2010:RS0125929`): »Auch dann, wenn mehrere Tätigkeiten parallel ausgeübt werden, ist für die Charakterisierung der „einen Tätigkeit“ iSd § 255 Abs 4 ASVG die Gesamttätigkeit maßgeblich.« (betrifft die Zählung der Monate, Eingabe)
* **OGH RS0100022** (`ECLI:AT:OGH0002:2002:RS0100022`, zur Fassung BGBl I 2000/43; Fortgeltung nicht geprüft): »Eine Verweisung im Sinne des § 255 Abs 4 ASVG idF BGBl I 2000/43 muss dann als zumutbar angesehen werden, wenn die Verweisungstätigkeit bereits bisher als eine Teiltätigkeit ausgeübt wurde und das Arbeitsumfeld dem bisherigen ähnlich ist.« (Bewertung, Eingabe)
* **OGH RS0084408** (`ECLI:AT:OGH0002:1995:RS0084408`): »Der im § 255 Abs 3 ASVG ausdrücklich vorgeschriebene Maßstab der Lohnhälfte ist auch nach Abs 1 der zitierten Gesetzesstelle und nach § 273 Abs 1 leg cit anzulegen.«

## Annahmen und Lesarten

* Ob die Arbeitsfähigkeit unter die Hälfte gesunken ist, ein Beruf angelernt ist oder eine Verweisung zumutbar ist, ist Bewertung.
* Ein erlernter Beruf und ein angelernter Beruf zählen gleich; ‚Berufsschutz‘ verlangt beides, Qualifikation und die Monate. Die Monate
  zählt der Aufrufer im jeweiligen Rahmenzeitraum (verlängert nach § 255 Abs 2 Satz 4, `rahmenMonate`).
* Ende der Ausbildung ist der frühere der beiden Zeitpunkte Abschluss und Beginn der Erwerbstätigkeit (Abs 2a ‚jedenfalls aber‘, im Ergebnis
  so RS0127798).
* Die Hälfte einer ungeraden Zahl von Kalendermonaten wird aufgerundet (‚zumindest in der Hälfte‘).
* Die Wege nach Abs 4, 6 und 7 sind neben Abs 1 und 3 selbständig (‚auch‘). Wer nie arbeitsfähig war, kann Abs 1 und 3 nicht erfüllen
  (‚herabgesunken‘); das muss in die Bewertung eingehen, für ihn bleibt Abs 7.

Keine Rechtsauskunft. Siehe README.

## Nicht modelliert

* @nicht-modelliert 10008147/p255/abs2/satz1: Begriff des angelernten Berufs; die Gleichhaltung ist Bewertung und steht als Eingabe `qualifiziert`.
* @nicht-modelliert 10008147/p255a/t1/satz2: Verfahrensregel (gesonderter Bescheid des Versicherungsträgers).
-/

-- Modultabelle: §§ 255, 255a ASVG (Berufsschutz, Verweisung, Härtefall, 60 Jahre, Abs 7), OGH RS0127798, RS0084497 | `asvg_berufsschutz_haelfte`, `asvg_taetigkeitsschutz_grenze`

set_option autoImplicit false

namespace AustrianLawLean.ASVG.Invaliditaet255

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Vollendung
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Ab diesem Stichtag rechnet das Modell (Fassung von § 255). -/
def fassungAb : Datum := ⟨2016, 1, 1⟩

/-- § 255 Abs 2a: Ende der Ausbildung als Monatszahl (`jahr * 12 + monat`): der frühere Zeitpunkt von Abschluss und Beginn einer
    Erwerbstätigkeit; ohne beides unbekannt.
    @key 10008147/p255/abs2a -/
def ausbildungsEnde : Option Nat → Option Nat → Option Nat
  | some a, some b => some (min a b)
  | some a, none => some a
  | none, b => b

theorem asvg_ausbildungsende_frueheres :
    ausbildungsEnde (some 24300) (some 24200) = some 24200 ∧ ausbildungsEnde (some 24100) (some 24200) = some 24100 ∧
    ausbildungsEnde none (some 24200) = some 24200 ∧ ausbildungsEnde (some 24100) none = some 24100 ∧ ausbildungsEnde none none = none := by
  decide

/-- § 255 Abs 2 Satz 2 und 3: Geforderte Pflichtversicherungsmonate mit Erwerbstätigkeit; `seitEnde` sind die Kalendermonate vom Ende der
    Ausbildung bis zum Stichtag. Unter 15 Jahren die Hälfte, mindestens zwölf; sonst 90.
    @key 10008147/p255/abs2/satz2
    @key 10008147/p255/abs2/satz3 -/
def gefordert (seitEnde : Nat) : Nat := if seitEnde < 180 then max 12 ((seitEnde + 1) / 2) else 90

theorem asvg_berufsschutz_haelfte :
    gefordert 10 = 12 ∧ gefordert 24 = 12 ∧ gefordert 25 = 13 ∧ gefordert 100 = 50 ∧ gefordert 101 = 51 ∧ gefordert 179 = 90 ∧
    gefordert 180 = 90 ∧ gefordert 400 = 90 := by decide

/-- § 255 Abs 2 Satz 4: Rahmenzeitraum in Monaten. Verlängert wird nur, wenn seit Ende der Ausbildung mehr als 15 Jahre liegen:
    um die Versicherungsmonate nach § 8 Abs 1 Z 2 lit a, d, e, g und Übergangsgeld (`sonstige`), Rehabilitations- und Umschulungsgeld
    höchstens 60.
    @key 10008147/p255/abs2/satz4 -/
def rahmenMonate (seitEnde sonstige rehaOderUmschulungsgeld : Nat) : Nat :=
  if 180 < seitEnde then 180 + sonstige + min 60 rehaOderUmschulungsgeld else 180

theorem asvg_rahmen_hoechstens_sechzig :
    rahmenMonate 180 10 100 = 180 ∧ rahmenMonate 181 10 100 = 250 ∧ rahmenMonate 181 0 59 = 239 ∧ rahmenMonate 181 0 60 = 240 ∧
    rahmenMonate 181 0 61 = 240 := by decide

/-- § 255 Abs 1 und 2: Berufsschutz (erlernter oder angelernter Beruf überwiegend ausgeübt). `monate`: die Pflichtversicherungsmonate
    im Rahmenzeitraum (`rahmenMonate`) mit qualifizierter oder Angestelltentätigkeit, ohne selbständige Zeiten (RS0129026).
    @key 10008147/p255/t1/satz1 -/
def berufsschutz (qualifiziert : Wertung) (seitEnde monate : Nat) : Wertung :=
  und qualifiziert (ofBool (decide (gefordert seitEnde ≤ monate)))

theorem asvg_berufsschutz_grenze :
    berufsschutz ja 200 89 = nein ∧ berufsschutz ja 200 90 = ja ∧ berufsschutz offen 200 90 = offen ∧ berufsschutz offen 200 89 = nein := by
  decide

/-- Eingaben zum Härtefall (§ 255 Abs 3a). -/
structure Haertefall where
  geburtstag : Datum
  arbeitslosMonateVorStichtag : Nat
  versicherungsmonate : Nat
  beitragsmonateErwerb : Nat
  nurGeringstesProfil : Wertung
  keinArbeitsplatzInEinemJahr : Wertung

/-- § 255 Abs 3b: Tätigkeit mit geringstem Anforderungsprofil. Ein Haltungswechsel zwischendurch schadet nicht; deshalb wirkt
    `wechseltZwischendurch` nicht auf das Ergebnis (`asvg_haltungswechsel_unschaedlich`).
    @key 10008147/p255/abs3b/satz1
    @key 10008147/p255/abs3b/satz2 -/
def geringstesProfil (leicht durchschnittlicherZeitdruck vorwiegendSitzend _wechseltZwischendurch : Bool) : Bool :=
  leicht && durchschnittlicherZeitdruck && vorwiegendSitzend

theorem asvg_haltungswechsel_unschaedlich (l z s : Bool) : geringstesProfil l z s true = geringstesProfil l z s false := rfl

theorem asvg_geringstes_profil_alle_merkmale :
    geringstesProfil true true true true = true ∧ geringstesProfil false true true true = false ∧
    geringstesProfil true false true true = false ∧ geringstesProfil true true false true = false := by decide

/-- § 255 Abs 3a: alle vier Voraussetzungen, Alter am Stichtag (beide Zählweisen der Vollendung).
    @key 10008147/p255/abs3a/satz1
    @key 10008147/p255/abs3a/z1
    @key 10008147/p255/abs3a/z2
    @key 10008147/p255/abs3a/z3
    @key 10008147/p255/abs3a/z4 -/
def haertefall (stichtag : Datum) (h : Haertefall) : Wertung :=
  und (einig (fun l => (tag l h.geburtstag 50).le stichtag))
    (und (ofBool (decide (12 ≤ h.arbeitslosMonateVorStichtag) && decide (360 ≤ h.versicherungsmonate) &&
        decide (240 ≤ h.beitragsmonateErwerb)))
      (und h.nurGeringstesProfil h.keinArbeitsplatzInEinemJahr))

/-- Muster: 55-Jährige, alle Zahlen erfüllt. -/
def musterHaertefall : Haertefall := ⟨⟨1971, 3, 10⟩, 12, 360, 240, ja, ja⟩

theorem asvg_haertefall_schwellen :
    haertefall ⟨2026, 5, 1⟩ musterHaertefall = ja ∧
    haertefall ⟨2026, 5, 1⟩ { musterHaertefall with arbeitslosMonateVorStichtag := 11 } = nein ∧
    haertefall ⟨2026, 5, 1⟩ { musterHaertefall with versicherungsmonate := 359 } = nein ∧
    haertefall ⟨2026, 5, 1⟩ { musterHaertefall with beitragsmonateErwerb := 239 } = nein ∧
    haertefall ⟨2026, 5, 1⟩ { musterHaertefall with keinArbeitsplatzInEinemJahr := offen } = offen ∧
    haertefall ⟨2021, 3, 1⟩ musterHaertefall = nein ∧ haertefall ⟨2021, 4, 1⟩ musterHaertefall = ja := by decide

/-- § 666 Abs 4: Alter beim Tätigkeitsschutz nach dem Stichtagsjahr (`none` vor 2013).
    @key 10008147/p666/abs4 -/
def schutzalter (jahr : Nat) : Option Nat :=
  if jahr < 2013 then none else if jahr ≤ 2014 then some 58 else if jahr ≤ 2016 then some 59 else some 60

theorem asvg_schutzalter_stufen :
    schutzalter 2012 = none ∧ schutzalter 2013 = some 58 ∧ schutzalter 2014 = some 58 ∧ schutzalter 2015 = some 59 ∧
    schutzalter 2016 = some 59 ∧ schutzalter 2017 = some 60 := by decide

/-- § 255 Abs 4 Z 1 und 1a: Rahmenzeitraum (180 Monate) verlängert um neutrale Monate und Übergangsgeld voll, um Rehabilitations- und
    Umschulungsgeld höchstens 60.
    @key 10008147/p255/abs4/satz3
    @key 10008147/p255/abs4/z1
    @key 10008147/p255/abs4/z1a -/
def rahmen4 (neutralOderUebergangsgeld rehaOderUmschulungsgeld : Nat) : Nat :=
  180 + neutralOderUebergangsgeld + min 60 rehaOderUmschulungsgeld

theorem asvg_rahmen4_hoechstens : rahmen4 0 60 = 240 ∧ rahmen4 0 61 = 240 ∧ rahmen4 0 59 = 239 ∧ rahmen4 70 0 = 250 := by decide

/-- § 255 Abs 4 Z 2: Krankengeldmonate (nur solche zu der Erwerbstätigkeit, RS0127738) zählen bis 24 zu den 120.
    @key 10008147/p255/abs4/z2 -/
def taetigkeitsMonate (ausgeuebt krankengeld : Nat) : Nat := ausgeuebt + min 24 krankengeld

theorem asvg_krankengeld_hoechstens_24 :
    taetigkeitsMonate 96 24 = 120 ∧ taetigkeitsMonate 96 30 = 120 ∧ taetigkeitsMonate 96 23 = 119 ∧ taetigkeitsMonate 95 30 = 119 := by decide

/-- Eingaben zum Tätigkeitsschutz (§ 255 Abs 4). `ausgeuebt`: Monate in „einer“ Tätigkeit im Rahmen; `ausserStande`: kann ihr auch mit
    zumutbaren Änderungen nicht nachgehen. -/
structure Taetigkeit where
  geburtstag : Datum
  ausgeuebt : Nat
  krankengeld : Nat
  ausserStande : Wertung

/-- § 255 Abs 4 Satz 1 und 2: Invalid wegen der bisherigen Tätigkeit.
    @key 10008147/p255/abs4/satz1
    @key 10008147/p255/abs4/satz2 -/
def taetigkeitsschutz (stichtag : Datum) (t : Taetigkeit) : Wertung :=
  if stichtag.lt fassungAb then offen
  else match schutzalter stichtag.jahr with
    | none => offen
    | some a =>
        und (einig (fun l => (tag l t.geburtstag a).le stichtag))
          (und (ofBool (decide (120 ≤ taetigkeitsMonate t.ausgeuebt t.krankengeld))) t.ausserStande)

/-- Muster: 61-Jähriger, 130 Monate in einer Tätigkeit. -/
def musterTaetigkeit : Taetigkeit := ⟨⟨1965, 2, 2⟩, 130, 0, ja⟩

theorem asvg_taetigkeitsschutz_grenze :
    taetigkeitsschutz ⟨2026, 3, 1⟩ musterTaetigkeit = ja ∧
    taetigkeitsschutz ⟨2025, 1, 1⟩ musterTaetigkeit = nein ∧
    taetigkeitsschutz ⟨2026, 3, 1⟩ { musterTaetigkeit with ausgeuebt := 119 } = nein ∧
    taetigkeitsschutz ⟨2026, 3, 1⟩ { musterTaetigkeit with ausgeuebt := 120 } = ja ∧
    taetigkeitsschutz ⟨2015, 3, 1⟩ musterTaetigkeit = offen := by decide

/-- § 255 Abs 7: Schon vor der ersten Beschäftigung außerstande und trotzdem 120 Beitragsmonate der Pflichtversicherung aus
    Erwerbstätigkeit (Teilversicherungszeiten zählen nicht, RS0126271).
    @key 10008147/p255/abs7 -/
def schonBeiEintritt (vorEintrittAusserStande : Wertung) (beitragsmonate : Nat) : Wertung :=
  und vorEintrittAusserStande (ofBool (decide (120 ≤ beitragsmonate)))

theorem asvg_abs7_monate :
    schonBeiEintritt ja 119 = nein ∧ schonBeiEintritt ja 120 = ja ∧ schonBeiEintritt offen 120 = offen ∧ schonBeiEintritt nein 500 = nein := by
  decide

/-- § 255 Abs 6: Nach erfolgreicher Rehabilitation (Ziel nach § 300 Abs 3 erreicht) auch invalid, wenn die Arbeitsfähigkeit in den neuen
    Berufen unter der Hälfte liegt.
    @key 10008147/p255/abs6 -/
def nachRehabilitation (zielErreicht : Bool) (unterHaelfteNeueBerufe : Wertung) : Wertung :=
  und (ofBool zielErreicht) unterHaelfteNeueBerufe

theorem asvg_abs6_nur_nach_reha : nachRehabilitation false ja = nein ∧ nachRehabilitation true ja = ja ∧ nachRehabilitation true offen = offen := by
  decide

/-- § 255 Abs 5: Eine Tätigkeit, für die die Person durch berufliche Rehabilitation mit Erfolg ausgebildet oder umgeschult wurde, ist
    jedenfalls zumutbar, auch wenn sie nach Abs 1 und 2 nicht verweisbar wäre; sonst sagt Abs 5 nichts.
    @key 10008147/p255/abs5 -/
def zumutbarNachUmschulung (erfolgreichAusgebildet : Bool) : Wertung := if erfolgreichAusgebildet then ja else offen

theorem asvg_abs5_nie_nein (b : Bool) : zumutbarNachUmschulung b ≠ nein := by cases b <;> decide

/-- Zwei Wege, die nach der Lage der Dinge gelten; bei offenem Berufsschutz nur, wenn beide gleich ausgehen. -/
def nachBeruf (schutz geschuetzt ungeschuetzt : Wertung) : Wertung :=
  match schutz with
  | ja => geschuetzt
  | nein => ungeschuetzt
  | offen => if geschuetzt = ungeschuetzt then geschuetzt else offen

/-- Eingaben zum Invaliditätsbegriff insgesamt. `unterHaelfteBeruf`: in jedem erlernten Beruf unter der Hälfte (Abs 1);
    `unterHaelfteEntgelt`: kann durch zumutbare Tätigkeit nicht mehr die Entgelthälfte erwerben (Abs 3). -/
structure Fall where
  berufsschutz : Wertung
  unterHaelfteBeruf : Wertung
  unterHaelfteEntgelt : Wertung
  haertefall : Wertung
  taetigkeitsschutz : Wertung
  nachRehabilitation : Wertung
  schonBeiEintritt : Wertung

/-- § 255 Abs 1, 3 und 3a mit den selbständigen Wegen der Abs 4, 6 und 7: Invalidität im Sinne des § 255 für Stichtage ab 2016.
    Abs 3a gilt nur ohne Berufsschutz.
    @key 10008147/p255/abs3 -/
def invalid (stichtag : Datum) (f : Fall) : Wertung :=
  if stichtag.lt fassungAb then offen
  else oder (nachBeruf f.berufsschutz f.unterHaelfteBeruf (oder f.unterHaelfteEntgelt f.haertefall))
    (oder f.taetigkeitsschutz (oder f.nachRehabilitation f.schonBeiEintritt))

/-- Muster: ohne Berufsschutz, Arbeitsfähigkeit vorhanden, keine Sonderwege. -/
def musterFall : Fall := ⟨nein, nein, nein, nein, nein, nein, nein⟩

theorem asvg_invalid_wege :
    invalid ⟨2026, 3, 1⟩ musterFall = nein ∧
    invalid ⟨2026, 3, 1⟩ { musterFall with unterHaelfteBeruf := ja } = nein ∧
    invalid ⟨2026, 3, 1⟩ { musterFall with berufsschutz := ja, unterHaelfteBeruf := ja } = ja ∧
    invalid ⟨2026, 3, 1⟩ { musterFall with berufsschutz := ja, unterHaelfteEntgelt := ja, haertefall := ja } = nein ∧
    invalid ⟨2026, 3, 1⟩ { musterFall with berufsschutz := offen, unterHaelfteBeruf := ja } = offen ∧
    invalid ⟨2026, 3, 1⟩ { musterFall with taetigkeitsschutz := ja } = ja ∧
    invalid ⟨2026, 3, 1⟩ { musterFall with schonBeiEintritt := ja } = ja ∧
    invalid ⟨2015, 3, 1⟩ { musterFall with schonBeiEintritt := ja } = offen := by decide

/-- § 255a Satz 1: Gesonderter Feststellungsantrag ausschließlich zur Prüfung von Rehabilitationsmaßnahmen und vor dem Pensionsantrag.
    Zu einem anderen Zweck nicht; danach sagt der Text nichts.
    @key 10008147/p255a/t1/satz1 -/
def feststellungsantrag (nurZurRehabilitationspruefung vorPensionsantrag : Bool) : Wertung :=
  if !nurZurRehabilitationspruefung then nein else if vorPensionsantrag then ja else offen

theorem asvg_feststellungsantrag_zweck :
    feststellungsantrag true true = ja ∧ feststellungsantrag false true = nein ∧ feststellungsantrag true false = offen := by decide

theorem asvg_invalid_ab_2016 :
    invalid ⟨2015, 12, 31⟩ musterFall = offen ∧ invalid ⟨2016, 1, 1⟩ musterFall = nein := by decide +kernel

/-- § 255 Abs 3 und 3a sind Wege nebeneinander. -/
theorem asvg_invalid_ungelernt_zwei_wege :
    invalid ⟨2026, 1, 1⟩ { musterFall with unterHaelfteEntgelt := ja } = ja ∧
    invalid ⟨2026, 1, 1⟩ { musterFall with haertefall := ja } = ja := by decide +kernel

/-- Am 50. Geburtstag am Stichtag ist das Alter erreicht; einen Tag später hängt es von der Zählweise ab. -/
theorem asvg_haertefall_geburtstag :
    haertefall ⟨2026, 5, 1⟩ { musterHaertefall with geburtstag := ⟨1976, 5, 1⟩ } = ja ∧
    haertefall ⟨2026, 5, 1⟩ { musterHaertefall with geburtstag := ⟨1976, 5, 2⟩ } = offen := by decide +kernel

theorem asvg_taetigkeitsschutz_geburtstag :
    taetigkeitsschutz ⟨2026, 5, 1⟩ { musterTaetigkeit with geburtstag := ⟨1966, 5, 1⟩ } = ja ∧
    taetigkeitsschutz ⟨2026, 5, 1⟩ { musterTaetigkeit with geburtstag := ⟨1966, 5, 2⟩ } = offen := by decide +kernel

theorem asvg_zumutbar_nach_umschulung :
    zumutbarNachUmschulung true = ja ∧ zumutbarNachUmschulung false = offen := by decide

end AustrianLawLean.ASVG.Invaliditaet255
