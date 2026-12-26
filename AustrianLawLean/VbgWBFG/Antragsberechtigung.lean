import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Vorarlberger Wohnbauförderungsgesetz: Wer wofür gefördert wird, Ersterwerb, Wohnbeihilfe, Verfügungsbeschränkungen (§§ 3, 15, 18, 20)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Vorarlberg, Wohnbauförderungsgesetz (Gesetzesnummer `20000363`), Fassung vom 26. Dezember 2026:
§ 3 (`LVB40004992`, seit 11. April 2015), § 15 (`LVB40033015`) und § 18 (`LVB40033016`, beide seit 1. Jänner 2018), § 20
(`LVB40041270`, seit 1. April 2021), § 25 (`LVB40041271`). Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Zitate (wörtlich, Auszüge in „…“):
* **§ 3 Abs 2 lit b:** „Gemeinden zur Errichtung und zum Ersterwerb von Mietwohnungen und zur Errichtung von Wohnheimen,“
* **§ 3 Abs 3:** „Als Ersterwerb gilt der erste Übergang des Eigentums an neuerrichteten Wohnhäusern und Wohnungen vom Errichter
  auf den Förderungswerber, sofern dieser innerhalb von drei Jahren ab Einlangen der vollständigen Meldung der Vollendung des
  Bauvorhabens an die Baubehörde erfolgt.“
* **§ 15:** „Wird der Eigentümer oder Mieter von Wohnraum, den er zur Deckung seines ständigen, dringenden Wohnbedarfs benötigt,
  durch den Wohnungsaufwand unzumutbar belastet, hat ihm das Land Wohnbeihilfe zu gewähren, sofern er die österreichische
  Staatsbürgerschaft besitzt oder nach dem Recht der Europäischen Union oder aufgrund eines Staatsvertrages gleichzustellen ist.“
* **§ 18 Abs 3 lit a:** Ausnahmen in den Richtlinien „vom Erfordernis der österreichischen Staatsbürgerschaft nach den §§ 3 Abs. 2
  lit. a, 10 Abs. 2, 15 und 19 Abs. 7“ (Auszug).
* **§ 18 Abs 3 lit b:** Ausnahmen „bei der Förderung von Neubauten für Härtefälle von der Voraussetzung des Ersterwerbs innerhalb
  der 3-Jahres-Frist nach § 3 Abs. 3,“
* **§ 18 Abs 4:** „Die Landesregierung kann im Einzelfall bei Vorliegen besonders berücksichtigungswürdiger Umstände zur
  Vermeidung sozialer Härten weitere Ausnahmen zulassen.“
* **§ 20 Abs 1:** „Über Förderungen kann – ausgenommen zur Sicherung des Förderungszweckes – weder durch Abtretung, Anweisung oder
  Verpfändung noch auf eine andere Weise verfügt werden; davon ausgenommen ist die Abtretung zur Sicherung von Ansprüchen durch die
  in Vorleistung getretene Sozialhilfebehörde.“
* **§ 20 Abs 1 Satz 2:** „Förderungen können von Dritten nicht in Exekution gezogen werden.“
* **§ 20 Abs 2:** „Rechtsgeschäfte zur Übertragung des Eigentums an gefördertem Wohnraum bedürfen der schriftlichen Zustimmung der
  Landesregierung, solange Kredite zur Förderung von Neubauten nicht zurückgezahlt sind.“

## Geltungsbeginn

`inAbs2Genannt` und `ersterwerb` antworten ab dem 11. April 2015 (Fassung des § 3), `wohnbeihilfeVoraussetzungen` ab dem
1. Jänner 2018 (Fassung des § 15), `verfuegungNichtVerboten` und `zustimmungNoetig` ab dem 1. April 2021
(Fassung des § 20); vorher `none`, ebenso für einen Stichtag vor der Gewährung. Die Funktionen zu § 20 geben auch für Förderungen, die vor dem 1. Jänner 1989
gewährt wurden, `none` (§ 25 Abs 4: für sie gilt das bisherige Recht). Die früheren Fassungen sind nicht modelliert (§ 3 kannte damals etwa Darlehen statt Krediten).

## Rechtsprechung

Abgefragt am 26. 12. 2026 mit `ris.py judikatur`: die Norm ‚Vlbg WBFG §15‘ (LVwG) ohne Treffer; die Volltextsuche
‚Wohnbauförderungsgesetz‘ (LVwG 48, VwGH 30 Treffer) ergab nach den Normangaben keine Entscheidung zu den geltenden
Bestimmungen.

## Befunde

* **§ 18 Abs 3 lit a verweist auf § 19 Abs 7, den es nicht mehr gibt.** § 19 hat in der geltenden Fassung fünf Absätze. Die
  Fassung des § 19 von 2015 (`LVB40005010`) hatte noch einen Abs 7 (Pflichten der Gemeinden bei der Vergabe geförderter
  Wohnungen), die Fassung seit 2018 (`LVB40033017`) nicht mehr. Dort steht auch kein Erfordernis der Staatsbürgerschaft. Die
  frühere Pflicht steht jetzt in § 19b Abs 1. Art. XI LGBl. Nr. 78/2017 hat § 19 Abs 7 aufgehoben und § 18 Abs 3 nicht angepasst.
  Das Modell führt den Verweis nicht als Voraussetzung.
* **Eine Gemeinde wird für ein Wohnheim nur bei der Errichtung genannt, nicht beim Ersterwerb** (`gemeinde_wohnheim`), anders
  als gemeinnützige Bauvereinigungen.
* **Nach Ablauf der drei Jahre ist der Ersterwerb noch nicht endgültig verloren** (`ersterwerb_haertefall`): § 18 Abs 3 lit b und
  Abs 4 erlauben Ausnahmen; ohne Entscheidung darüber ist das Ergebnis `offen`.

## Annahmen und Lesarten

* Die Dreijahresfrist rechnet nach § 902 Abs 2 ABGB. Ob das Ende bei dieser Höchstfrist auf einem freien Tag rückt, ist im Gesetz
  nicht gesagt: Zwischen dem rechnerischen Ende und dem nach der Regel (`Regel.zivilrecht`) verschobenen ist das Ergebnis `offen`.
* Ein Übergang **vor** dem Einlangen der Meldung liegt nicht „innerhalb von drei Jahren ab“ ihr; ob er trotzdem Ersterwerb ist,
  sagt der Text nicht: `offen` (mit Ausnahme `ja`).
* `zustimmungNoetig` ohne offenen Neubaukredit ist `offen`, nicht „nein“: § 14 Abs 2 sieht ein Veräußerungsverbot zugunsten des
  Landes vor, § 7 Abs 1 lit b knüpft die Rückforderung von Zuschüssen an die Übertragung ohne Zustimmung.
* Bei der Eigentumswohnung wird vorausgesetzt, dass sie dem Eigenbedarf dient.
* § 3 Abs 2 spricht von Förderung „zu gewähren“, § 19 Abs 2 sagt: „Ein Rechtsanspruch auf die Gewährung einer Förderung besteht
  nicht.“ Die Funktionen prüfen nur Voraussetzungen, nie einen Anspruch.

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt): § 15 „hat ihm das Land Wohnbeihilfe zu gewähren“ neben
§ 19 Abs 2 „Ein Rechtsanspruch auf die Gewährung einer Förderung besteht nicht.“

## Nicht modelliert

* § 3 Abs 2 lit a Z 5 im Einzelnen (Erweiterung, baulich nicht abgeschlossen) außer als Gegenstand `erweiterung`.
* Langfristig Aufenthaltsberechtigte (Art 11 der Richtlinie 2003/109/EG, EuGH C-94/20): § 15 verweist auf die Gleichstellung nach
  dem Unionsrecht; wie weit sie reicht, ist Eingabe `staatsbuergerOderGleich`.
* § 16 (Höhe der Wohnbeihilfe): `VbgWBFG.Foerderungswerber.wohnbeihilfeHoehe`.
* Ob jemand unzumutbar belastet ist (Verordnung nach § 18 Abs 1 lit j): eine Wertung.
* § 18 Abs 1 und 2 (Richtlinien), Abs 3 lit c bis e (weitere Ausnahmen).
* @nicht-modelliert 20000363/p20/abs1/satz2: Schutz vor der Exekution Dritter; die Rechtsfolge steht wörtlich oben, zu rechnen ist nichts.
* @nicht-modelliert 20000363/p25/t1: Überschrift des Schlussabschnitts.
* @nicht-modelliert 20000363/p25/abs7: Inkrafttreten der Novelle LGBl. Nr. 9/2006.
* @nicht-modelliert 20000363/p25/abs8: Kundmachungsvorbehalt zu § 19a Abs 4.
* @nicht-modelliert 20000363/p25/abs9: Inkrafttreten des Art. XI LGBl. Nr. 78/2017.
* @nicht-modelliert 20000363/p25/abs10: erstmalige Anwendung des Tarifs nach § 24.
* @nicht-modelliert 20000363/p25/abs11: Inkrafttreten der Änderung von 2020 am 1. April 2021.
* @nicht-modelliert 20000363/p25/abs2: Inkraftsetzung der Richtlinien mit 1. Jänner 1989.
* @nicht-modelliert 20000363/p25/abs3: Außerkrafttreten früherer Gesetze.
* @nicht-modelliert 20000363/p25/abs5: erstmalige Bestellung des Beirats.
* @nicht-modelliert 20000363/p25/abs6: Außerkrafttreten und Übergang früherer Novellen.
* @nicht-modelliert 20000363/p18/abs1: Verordnungsermächtigung mit Inhaltskatalog für die Richtlinien.
* @nicht-modelliert 20000363/p18/abs2: Befugnis zur Regelung der Rechtsnachfolge in den Richtlinien.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 3, 15, 18 Abs 3 und 4, 20 Wohnbauförderungsgesetz Vorarlberg | `gemeinde_wohnheim`, `ersterwerb_haertefall`

namespace AustrianLawLean.VbgWBFG.Antragsberechtigung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende

/-- Die Förderarten des § 3 Abs 1.
    @key p3/abs1 -/
inductive Foerderart where
  | kredit
  | rueckzuerstattenderSchuldendienstzuschuss
  | einmalzuschuss
  deriving DecidableEq, Repr

/-- Die Förderungswerber nach § 3 Abs 2 lit a bis f. -/
inductive Werber where
  /-- lit a: natürliche Person mit österreichischer Staatsbürgerschaft oder gleichzustellen. -/
  | natuerlichePerson (staatsbuergerOderGleich : Bool)
  | gemeinde
  | bauvereinigung
  | unternehmung
  /-- lit e: juristische Person oder Personengesellschaft. -/
  | juristischePerson
  /-- lit f: gemeinnützige, mildtätige oder kirchliche Körperschaft, Anstalt oder Stiftung. -/
  | gemeinnuetzigeKoerperschaft
  deriving DecidableEq, Repr

/-- Was gefördert wird. -/
inductive Gegenstand where
  | eigenheim
  | eigentumswohnung
  | mietwohnung
  | kaufanwartschaftswohnung
  | wohnheim
  | dienstnehmerwohnung
  /-- Wohnungen durch Zu-, Ein- und Umbauten (lit a Z 4). -/
  | umbauwohnung
  /-- Wohnungserweiterung (lit a Z 5). -/
  | erweiterung
  deriving DecidableEq, Repr

inductive Aktion where
  | errichtung
  | ersterwerb
  deriving DecidableEq, Repr

/-- § 3 Abs 2: Zählt die Aufzählung diese Kombination auf? Bei lit a Z 4 und Z 5 ist nur die Errichtung genannt. -/
def aufgezaehlt : Werber → Gegenstand → Aktion → Bool
  | .natuerlichePerson true, .eigenheim, _ => true
  | .natuerlichePerson true, .eigentumswohnung, _ => true
  | .natuerlichePerson true, .mietwohnung, _ => true
  | .natuerlichePerson true, .umbauwohnung, .errichtung => true
  | .natuerlichePerson true, .erweiterung, .errichtung => true
  | .gemeinde, .mietwohnung, _ => true
  | .gemeinde, .wohnheim, .errichtung => true
  | .bauvereinigung, .mietwohnung, _ => true
  | .bauvereinigung, .kaufanwartschaftswohnung, _ => true
  | .bauvereinigung, .wohnheim, _ => true
  | .unternehmung, .dienstnehmerwohnung, _ => true
  | .juristischePerson, .mietwohnung, _ => true
  | .gemeinnuetzigeKoerperschaft, .mietwohnung, _ => true
  | .gemeinnuetzigeKoerperschaft, .wohnheim, _ => true
  | _, _, _ => false

/-- § 3 Abs 2: `aufgezaehlt`, ab dem 11. April 2015.
    @key p3/abs2 -/
def inAbs2Genannt (w : Werber) (g : Gegenstand) (a : Aktion) (stichtag : Datum) : Option Bool :=
  if Datum.lt stichtag ⟨2015, 4, 11⟩ then none else some (aufgezaehlt w g a)

/-- § 3 Abs 3 mit § 18 Abs 3 lit b und Abs 4: Ist der Übergang ein Ersterwerb im Sinn des Gesetzes (oder durch eine Ausnahme
    gleich behandelt)? `meldung` ist das Einlangen der vollständigen Vollendungsmeldung bei der Baubehörde, `ausnahme` die
    Entscheidung über eine Härtefall- oder Einzelfallausnahme. `none` vor dem 11. April 2015 und für Wohnraum mit baubehördlicher
    Benützungsbewilligung vor dem 1. Jänner 2002 (§ 25 Abs 6: dort gilt § 3 Abs 3 in der früheren Fassung).
    @key p25/abs6
    @key p3/abs3
    @key p18/abs3
    @key p18/abs4 -/
def ersterwerb (erstmalig vomErrichter benuetzungsbewilligungVor2002 : Bool) (meldung uebergang : Datum) (ausnahme : Wertung := .offen)
    (r : Regel := Regel.zivilrecht) (k : Fristkalender := argKalender) : Option Wertung :=
  if Datum.lt uebergang ⟨2015, 4, 11⟩ || benuetzungsbewilligungVor2002 then none
  else some <|
    if !(erstmalig && vomErrichter) then .nein
    else if Datum.lt uebergang meldung then Wertung.oder .offen ausnahme
    -- Meldungen vor 2000 liegen mehr als drei Jahre vor jedem Übergang ab 2015 (`Datum.toTag` zählt erst ab 2000).
    else if Datum.lt meldung ⟨2000, 1, 1⟩ then ausnahme
    else
      if Datum.le uebergang (meldung.plusJahre 3) then .ja
      else if (Regel.ende r k (meldung.plusJahre 3).toTag).rechtzeitig uebergang.toTag = .nein then ausnahme
      else Wertung.oder .offen ausnahme

/-- § 15 mit § 18 Abs 3 lit a und Abs 4: Die Voraussetzungen der Wohnbeihilfe. `ausnahme` ist eine Ausnahme vom Erfordernis der
    Staatsbürgerschaft (Richtlinien oder Einzelfall). `ja` heißt: Die Voraussetzungen des § 15 sind erfüllt (kein Rechtsanspruch,
    § 19 Abs 2). `none` vor dem 1. Jänner 2018.
    @key p15 -/
def wohnbeihilfeVoraussetzungen (eigentuemerOderMieter bedarfStaendigDringend : Bool) (unzumutbarBelastet : Wertung)
    (staatsbuergerOderGleich : Bool) (ausnahme : Wertung := .offen) (stichtag : Datum) : Option Wertung :=
  if Datum.lt stichtag ⟨2018, 1, 1⟩ then none
  else some <|
    Wertung.und (Wertung.ofBool (eigentuemerOderMieter && bedarfStaendigDringend))
      (Wertung.und unzumutbarBelastet (Wertung.oder (Wertung.ofBool staatsbuergerOderGleich) ausnahme))

/-- § 25 Abs 1 und 4: Das Gesetz gilt seit 1. Jänner 1989; auf früher gewährte Förderungen ist das bisherige Recht
    weiterhin anzuwenden.
    @key 20000363/p25/abs1
    @key 20000363/p25/abs4 -/
def inkrafttreten : Datum := ⟨1989, 1, 1⟩

/-- Die Verfügungen des § 20 Abs 1. -/
inductive Verfuegung where
  /-- Zur Sicherung des Förderungszweckes. -/
  | zurSicherungDesFoerderungszwecks
  /-- Abtretung zur Sicherung von Ansprüchen der in Vorleistung getretenen Sozialhilfebehörde. -/
  | abtretungAnSozialhilfebehoerde
  /-- Sonstige Abtretung, Anweisung, Verpfändung oder andere Verfügung. -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 20 Abs 1 Satz 1: Darf über die Förderung so verfügt werden? `none` vor dem 1. April 2021 und für einen Stichtag vor der
    Gewährung.
    @key p20/abs1/satz1 -/
def verfuegungNichtVerboten (v : Verfuegung) (gewaehrt stichtag : Datum) : Option Bool :=
  if Datum.lt stichtag ⟨2021, 4, 1⟩ || Datum.lt gewaehrt inkrafttreten || Datum.lt stichtag gewaehrt then none
  else some (match v with
    | .sonstige => false
    | _ => true)

/-- § 20 Abs 2: Bedarf die Eigentumsübertragung der schriftlichen Zustimmung der Landesregierung? `ja`, solange ein Neubaukredit
    offen ist, sonst `offen` (andere Bestimmungen, §§ 7 und 14). `none` vor dem 1. April 2021 und für einen Stichtag vor der
    Gewährung.
    @key p20/abs2 -/
def zustimmungNoetig (neubaukreditOffen : Bool) (gewaehrt stichtag : Datum) : Option Wertung :=
  if Datum.lt stichtag ⟨2021, 4, 1⟩ || Datum.lt gewaehrt inkrafttreten || Datum.lt stichtag gewaehrt then none
  else some (if neubaukreditOffen then .ja else .offen)

/-! ## Beispiele -/

theorem gemeinde_wohnheim :
    inAbs2Genannt .gemeinde .wohnheim .errichtung ⟨2025, 1, 1⟩ = some true ∧
    inAbs2Genannt .gemeinde .wohnheim .ersterwerb ⟨2025, 1, 1⟩ = some false ∧
    inAbs2Genannt .bauvereinigung .wohnheim .ersterwerb ⟨2025, 1, 1⟩ = some true := by decide +kernel

example : inAbs2Genannt (.natuerlichePerson true) .eigenheim .ersterwerb ⟨2025, 1, 1⟩ = some true ∧
    inAbs2Genannt (.natuerlichePerson false) .eigenheim .ersterwerb ⟨2025, 1, 1⟩ = some false ∧
    inAbs2Genannt (.natuerlichePerson true) .umbauwohnung .ersterwerb ⟨2025, 1, 1⟩ = some false ∧
    inAbs2Genannt .unternehmung .dienstnehmerwohnung .errichtung ⟨2025, 1, 1⟩ = some true ∧
    inAbs2Genannt .juristischePerson .eigenheim .errichtung ⟨2025, 1, 1⟩ = some false ∧
    inAbs2Genannt .gemeinde .mietwohnung .ersterwerb ⟨2015, 4, 10⟩ = none := by decide +kernel

/-- Meldung am 4. April 2022: Die drei Jahre enden am Freitag, dem 4. April 2025. Danach nur noch die Ausnahme. -/
theorem ersterwerb_grenze :
    ersterwerb true true false ⟨2022, 4, 4⟩ ⟨2025, 4, 4⟩ .nein = some .ja ∧
    ersterwerb true true false ⟨2022, 4, 4⟩ ⟨2025, 4, 5⟩ .nein = some .nein := by decide +kernel

/-- Fällt das rechnerische Ende auf einen Feiertag (Donnerstag, 1. Mai 2025), ist der nächste Tag offen: Die Verschiebung ist eine
    Lesart. -/
theorem ersterwerb_feiertag :
    ersterwerb true true false ⟨2022, 5, 1⟩ ⟨2025, 5, 1⟩ .nein = some .ja ∧
    ersterwerb true true false ⟨2022, 5, 1⟩ ⟨2025, 5, 2⟩ .nein = some .offen ∧
    ersterwerb true true false ⟨2022, 5, 1⟩ ⟨2025, 5, 3⟩ .nein = some .nein := by decide +kernel

theorem ersterwerb_haertefall :
    ersterwerb true true false ⟨2022, 4, 4⟩ ⟨2026, 1, 1⟩ = some .offen ∧
    ersterwerb true true false ⟨2022, 4, 4⟩ ⟨2026, 1, 1⟩ .ja = some .ja ∧
    ersterwerb false true false ⟨2022, 4, 4⟩ ⟨2023, 1, 1⟩ .ja = some .nein ∧
    ersterwerb true true false ⟨2022, 4, 4⟩ ⟨2022, 1, 1⟩ = some .offen ∧
    ersterwerb true true false ⟨2022, 4, 4⟩ ⟨2022, 1, 1⟩ .ja = some .ja ∧
    ersterwerb true true false ⟨1998, 1, 1⟩ ⟨2016, 1, 1⟩ .nein = some .nein ∧
    ersterwerb true true true ⟨1998, 1, 1⟩ ⟨2016, 1, 1⟩ .ja = none ∧
    ersterwerb true true false ⟨2014, 1, 1⟩ ⟨2015, 4, 10⟩ = none := by decide +kernel

theorem wohnbeihilfe_beispiele :
    wohnbeihilfeVoraussetzungen true true .ja true .offen ⟨2025, 1, 1⟩ = some .ja ∧
    wohnbeihilfeVoraussetzungen true true .ja false .offen ⟨2025, 1, 1⟩ = some .offen ∧
    wohnbeihilfeVoraussetzungen true true .ja false .nein ⟨2025, 1, 1⟩ = some .nein ∧
    wohnbeihilfeVoraussetzungen true false .ja true .offen ⟨2025, 1, 1⟩ = some .nein ∧
    wohnbeihilfeVoraussetzungen true true .offen true .offen ⟨2025, 1, 1⟩ = some .offen ∧
    wohnbeihilfeVoraussetzungen true true .ja true .offen ⟨2017, 12, 31⟩ = none := by decide +kernel

theorem vbg_verfuegung_beispiele :
    verfuegungNichtVerboten .sonstige ⟨2020, 1, 1⟩ ⟨2025, 1, 1⟩ = some false ∧
    verfuegungNichtVerboten .abtretungAnSozialhilfebehoerde ⟨2020, 1, 1⟩ ⟨2025, 1, 1⟩ = some true ∧
    verfuegungNichtVerboten .zurSicherungDesFoerderungszwecks ⟨2020, 1, 1⟩ ⟨2025, 1, 1⟩ = some true ∧
    verfuegungNichtVerboten .sonstige ⟨1988, 12, 31⟩ ⟨2025, 1, 1⟩ = none ∧
    verfuegungNichtVerboten .sonstige ⟨2020, 1, 1⟩ ⟨2021, 3, 31⟩ = none ∧
    verfuegungNichtVerboten .sonstige ⟨2025, 1, 2⟩ ⟨2025, 1, 1⟩ = none ∧
    zustimmungNoetig true ⟨2025, 1, 2⟩ ⟨2025, 1, 1⟩ = none ∧
    zustimmungNoetig true ⟨2020, 1, 1⟩ ⟨2025, 1, 1⟩ = some .ja ∧
    zustimmungNoetig false ⟨2020, 1, 1⟩ ⟨2025, 1, 1⟩ = some .offen := by decide +kernel

/-- Die Grenzen der §§ 20 und 25: Stichtag 1. April 2021, Gewährung am 1. Jänner 1989 und Stichtag am Tag der Gewährung zählen
schon; die Tage davor nicht. -/
theorem vbg_verfuegung_grenzen :
    verfuegungNichtVerboten .sonstige ⟨2020, 1, 1⟩ ⟨2021, 4, 1⟩ = some false ∧
    verfuegungNichtVerboten .sonstige ⟨1989, 1, 1⟩ ⟨2025, 1, 1⟩ = some false ∧
    verfuegungNichtVerboten .sonstige ⟨2025, 1, 1⟩ ⟨2025, 1, 1⟩ = some false ∧
    zustimmungNoetig true ⟨2020, 1, 1⟩ ⟨2021, 4, 1⟩ = some .ja ∧
    zustimmungNoetig true ⟨2020, 1, 1⟩ ⟨2021, 3, 31⟩ = none ∧
    zustimmungNoetig true ⟨1989, 1, 1⟩ ⟨2025, 1, 1⟩ = some .ja ∧
    zustimmungNoetig true ⟨1988, 12, 31⟩ ⟨2025, 1, 1⟩ = none ∧
    zustimmungNoetig true ⟨2025, 1, 1⟩ ⟨2025, 1, 1⟩ = some .ja := by decide +kernel

end AustrianLawLean.VbgWBFG.Antragsberechtigung
