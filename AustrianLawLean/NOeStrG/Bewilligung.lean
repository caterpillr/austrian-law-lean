import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# NÖ Straßengesetz 1999: Bewilligung, öffentliches Interesse und Parteien (§§ 12, 12a, 13)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Niederösterreich, Gesetzesnummer 20000791, Abruf am 31. Dezember 2026. Dokumentnummern:
§ 12 `LNO40082850` (seit 1. 1. 2026), frühere Fassung `LNO40007539` (1. 1. 2015 bis 31. 12. 2025), § 12a `LNO40007540`,
§ 13 `LNO40007541`, § 27 `LNO40082868`. Die §§ 12a und 13 gelten in dieser Fassung seit 1. 1. 2015 (Erfassungsstichtag des RIS).

Zitate:
* **§ 12 Abs 1:** „Für den Bau und die Umgestaltung einer öffentlichen Straße ist eine Bewilligung der Behörde erforderlich.“ und
  „Bau und Umgestaltungen von diesen Straßen,“ „bei denen keine Rechte von Parteien nach § 13 Abs. 1 Z 2 bis 5 berührt werden oder“
  „denen von diesen Parteien nachweisbar zugestimmt wurde,“ „bedürfen keiner Bewilligung.“
* **§ 12 Abs 1 in der Fassung bis 31. 12. 2025** (`LNO40007539`): „Umgestaltungen von diesen Straßen,“ … „bedürfen keiner Bewilligung.“
* **§ 12 Abs 3:** „Werden innerhalb dieser Frist keine Einwendungen erhoben, erlischt die Parteistellung.“ Die Frist: „binnen einer Frist
  von zwei Wochen ab der Zustellung der Verständigung“.
* **§ 12 Abs 4:** „Wird eine mündliche Verhandlung durchgeführt, ist eine Verständigung nach Abs. 3 nicht erforderlich.“
* **§ 12 Abs 3 in der Fassung bis 31. 12. 2025:** „Die Behörde hat vor Erteilung der Bewilligung eine mündliche Verhandlung abzuhalten“.
* **§ 12 Abs 5:** „Die Verhandlung ist mindestens zwei Wochen vor dem Verhandlungstag durch Anschlag an der Amtstafel der Gemeinden, in
  denen die Baumaßnahmen durchgeführt werden sollen, kundzumachen.“
* **§ 12 Abs 6:** „Liegt ein Widerspruch zu den Bestimmungen der §§ 9, 12a oder 13 Abs. 2 vor, der nicht durch Auflagen im
  Bewilligungsbescheid beseitigt werden kann, ist der Antrag abzuweisen.“
* **§ 12a Abs 2:** „Ein Straßenbauvorhaben liegt insbesondere dann im öffentlichen Interesse, wenn“ …
* **§ 13 Abs 1:** „Nachbarn (Z. 3) sind nur dann Parteien, wenn sie durch den geplanten Straßenbau und dessen Benützung in den in
  Abs. 2 erschöpfend festgelegten subjektiv-öffentlichen Rechten berührt sind.“
* **§ 27 Abs 3:** „Am 1. Jänner anhängige Verfahren sind nach der Rechtslage vor Inkrafttreten des § 2 in der Fassung LGBl. Nr. 104/2025
  weiterzuführen.“

## Lesarten

* Der Anschlag im Hausflur (`anschlagZulaessig`, `anschlagWirkt`) gilt erst seit 2026; diese Funktionen haben keinen Stichtag.
* Die zwei Wochen des § 12 Abs 5 werden als Mindestabstand rückwärts gerechnet; die Kundmachung am gleichen Wochentag zwei
  Wochen vorher genügt.

## Spannungen

### Eine andere Zufahrt muss nach dem VwGH zumutbar sein
**Art:** Einschränkung

**Wortlaut:** § 13 Abs 2 Z 3 NÖ Straßengesetz 1999: „wenn das Grundstück über keinen anderen Zugang oder keine andere Zufahrt auf der Straße erreicht werden kann“ (LNO40007541)

**Rechtsprechung:** VwGH 27. 10. 2018, Ra 2016/06/0055: »Entscheidend ist, dass eine zumutbare Zufahrtsmöglichkeit, die der bisherigen annähernd entspricht, nach wie vor besteht«

**Modell:** folgt dem VwGH (`zumutbarerAndererZugang`): Eine unzumutbare andere Zufahrt nimmt das Recht nicht.

## Geltungsbeginn

Die Fristen des § 12 Abs 3 gelten erst für Anträge seit 2026; die Aussetzung der Verfahrensfristen im Frühjahr 2020
(COVID-19-VwBG) kann sie darum nicht berühren. Die zwei Wochen des § 12 Abs 5 sind ein Mindestabstand vor der Verhandlung, keine Frist, in
der ein Anbringen einzubringen ist, und werden darum auch für 2020 ohne Zuschlag gerechnet.

§ 27 Abs 3 setzt § 12 Abs 1, 3 und 4 in der Fassung LGBl. Nr. 104/2025 am 1. 1. 2026 in Kraft und lässt anhängige Verfahren nach der
früheren Rechtslage weiterlaufen. `rechtslage` richtet sich deshalb nach dem Tag des Antrags: davor die frühere Fassung (anhängig oder
schon beendet), danach die neue. Ein Antrag am 1. 1. 2026 selbst ist am 1. Jänner „anhängig“ und zugleich unter der neuen Fassung
eingebracht; dort sagt das Modell `offen` (Lesart). Vor dem 1. 1. 2015 sagt es nichts.

## Rechtsprechung

Abgefragt am 31. 12. 2026 (VwGH und LVwG, Normen „LStG NÖ 1999 §12“ mit 45 und 43 Treffern, „§12a“ mit 7 und 11, „§13“ mit 41 und 99,
davon beim LVwG 50 abgerufen). Nicht alle Rechtssätze sind einzeln ausgewertet. Verwendet:

* **VwGH 27. 10. 2018, Ra 2016/06/0055** (ECLI:AT:VWGH:2018:RA2016060055.L01): »Ein Anspruch auf eine weitere, allenfalls bequemere
  Zufahrt wird durch § 13 Abs. 2 Z. 3 NÖ LStG 1999 nicht vermittelt. Entscheidend ist, dass eine zumutbare Zufahrtsmöglichkeit, die
  der bisherigen annähernd entspricht, nach wie vor besteht«. Eingabe `zumutbarerAndererZugang`.
* **LVwG Niederösterreich 21. 9. 2015, LVwG-AV-576/001-2015** (ECLI:AT:LVWGNI:2015:LVwG.AV.576.001.2015): „Berührt“ in § 12 Abs 1 und
  § 13 Abs 1 ist im Sinn von »verletzt werden können« zu verstehen. Die Eingaben `rechteBeruehrt` und die Felder von `Rechte` fragen
  darum nach der Möglichkeit einer Verletzung.
* **LVwG Niederösterreich 24. 1. 2025, LVwG-AV-2/001-2025** (ECLI:AT:LVWGNI:2025:LVwG.AV.2.001.2025): Die bloße Berufung auf das
  Eigentum ist keine taugliche Einwendung nach § 42 Abs 1 AVG (zum AVG; für die Einwendungen nach § 12 Abs 3 nur Analogie).
  `einwendung` in `parteistellungErloschen` meint eine taugliche Einwendung.
* **VwGH 22. 12. 2023, Ra 2023/06/0216** (ECLI:AT:VWGH:2023:RA2023060216.L01): »Eigentümer als Parteien im Sinn des § 13 Abs. 1 Z 2
  NÖ LStG 1999 können auch die Notwendigkeit der Errichtung der Straße und die gewählte Variante in Frage stellen.« Das öffentliche
  Interesse nach § 12a gibt ihnen kein subjektiv-öffentliches Recht. Das Modell rechnet nur, wer Partei ist, nicht, was die Partei
  einwenden kann.
* **VwGH 30. 1. 2007, 2005/05/0311**: »Ein Verwaltungsverfahren ist anhängig, wenn es noch nicht rechtskräftig abgeschlossen ist«
  (zum Übergang beim Inkrafttreten des Gesetzes 1999). Für § 27 Abs 3 Analogie; `rechtslage` stellt auf den Antragstag ab, weil ein
  früher gestellter Antrag entweder am 1. 1. 2026 anhängig oder schon abgeschlossen war.
* **LVwG Niederösterreich 22. 10. 2024, LVwG-AV-1018/001-2024** (ECLI:AT:LVWGNI:2024:LVwG.AV.1018.001.2024): Die Einwendung unzumutbaren Lärms ist unzulässig, weil § 13 Abs 2
  dieses Recht nicht nennt (bestätigt den Wortlaut).

## Befunde

* **Seit 2026 kann auch ein Neubau ohne Bewilligung bleiben (`noe_neubau_ohne_bewilligung_erst_seit_2026`):** Berührt der Bau keine
  Rechte der Parteien nach § 13 Abs 1 Z 2 bis 5 oder stimmen diese nachweisbar zu, braucht er seit 1. 1. 2026 keine Bewilligung.
  Davor galt das nur für die Umgestaltung. Die Unberührtheit und die Zustimmung sind Eingaben.
* **Ohne Verhandlung entscheiden zwei Wochen über die Parteistellung (`noe_einwendungen_zwei_wochen`):** Wer nach der Verständigung keine
  Einwendungen binnen zwei Wochen einbringt, verliert die Parteistellung. Die Aufgabe zur Post oder das Absenden in der Frist genügt
  (§ 33 Abs 3 AVG, `noe_einwendungen_postlauf`). Endet die Frist an einem Samstag, Sonntag, Feiertag, Karfreitag oder 24. Dezember,
  rückt sie nach § 33 Abs 2 AVG auf den nächsten Werktag;
  die Verschiebungsregel ist Eingabe (§ 33 AVG für die Behörden dieses Gesetzes als Lesart des Aufrufers). Bei einer Verhandlung gilt diese
  Regel nicht; was dort gilt, sagt das Modell nicht.
* **Eine zumutbare andere Zufahrt genügt (`noe_zumutbare_zufahrt_reicht`):** Besteht sie, berührt der Verlust der bisherigen das Recht
  nach § 13 Abs 2 Z 3 nicht (VwGH Ra 2016/06/0055).
* **Ein Nachbar ist nur mit einem berührten Recht Partei (`noe_nachbar_ohne_recht_nicht_partei`):** Angrenzen allein genügt nicht.
  Die drei Rechte sind abschließend; Lärm gehört nicht dazu.
* **Das öffentliche Interesse wird nie verneint (`noe_interesse_nie_nein`):** § 12a Abs 2 nennt Beispiele („insbesondere“). Fehlen sie,
  folgt daraus nicht, dass kein Interesse besteht.

## Nicht modelliert

* @nicht-modelliert 20000791/p12/abs7: dingliche Wirkung der Bewilligung, ohne Eingaben.
* @nicht-modelliert 20000791/p12a/abs1: Prüfungsauftrag an die Behörde; das Ergebnis steht in `oeffentlichesInteresse`.
* @nicht-modelliert 20000791/p12a/abs3: übergeordneter Bedarf, Prognosezeitraum von 20 Jahren und Vernetzung; Eingabe `uebergeordneterBedarf`.
* @nicht-modelliert 20000791/p12a/abs4: Abwägung der Interessen, Wertung der Behörde.
* § 9 (Grundsätze des Straßenbaus): Widerspruch dazu ist Eingabe `widerspruch`.
* Kein Fall der früheren Fassung zum Sachverständigenbeweis (§ 12 Abs 4 alt) und kein Verfahren nach dem UVP-Gesetz: Ist ein
  Vorhaben UVP-pflichtig, wendet die UVP-Behörde die Genehmigungsbestimmungen in einem gemeinsamen Verfahren mit an (§ 3 Abs 3
  UVP-G 2000); die Einwendungsfrist dieses Moduls gilt dort nicht. § 12 selbst nennt diese Ausnahme nicht.
* Nach welchem Recht Bescheide aus der Zeit vor diesem Gesetz behandelt werden (§ 26 Abs 1), und die Vorhaben nach dem
  UVP-Übergangsrecht (§ 26 Abs 4: gelten als bewilligt; Abs 5: brauchen eine Bewilligung, auch ohne berührte Rechte).
-/

-- Modultabelle: §§ 12, 12a, 13 NÖ StraßenG 1999 (Bewilligung, Ausnahme ohne Rechtsberührung, Einwendungsfrist, Verhandlung, Bescheid, Parteien) | `noe_neubau_ohne_bewilligung_erst_seit_2026`, `noe_einwendungen_zwei_wochen`, `noe_nachbar_ohne_recht_nicht_partei`

namespace AustrianLawLean.NOeStrG.Bewilligung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Regel Ende Fristfunktion)

/-! ## Welche Fassung gilt -/

/-- Die Fassung des § 12, nach der ein Verfahren läuft. `offen`: Antrag am 1. 1. 2026; `nichtModelliert`: Antrag vor dem 1. 1. 2015. -/
inductive Rechtslage where
  | bis2025
  | seit2026
  | offen
  | nichtModelliert
  deriving DecidableEq, Repr

/-- § 27 Abs 3: Verfahren mit Antrag vor dem 1. 1. 2026 laufen nach der früheren Fassung, spätere nach der neuen. -/
def rechtslage (antrag : Datum) : Rechtslage :=
  if Datum.lt antrag ⟨2015, 1, 1⟩ then .nichtModelliert
  else if Datum.lt antrag ⟨2026, 1, 1⟩ then .bis2025
  else if antrag = ⟨2026, 1, 1⟩ then .offen
  else .seit2026

/-! ## Bewilligungspflicht (§ 12 Abs 1) -/

/-- Bau oder Umgestaltung. -/
inductive Art where
  | bau
  | umgestaltung
  deriving DecidableEq, Repr

/-- Ein Vorhaben an einer öffentlichen Straße. -/
structure Vorhaben where
  art : Art
  /-- Ist die Straße öffentlich (§ 4 Z 3)? -/
  oeffentlich : Bool
  /-- Werden Rechte von Parteien nach § 13 Abs 1 Z 2 bis 5 berührt? -/
  rechteBeruehrt : Wertung
  /-- Haben alle Parteien, deren Rechte berührt sind, nachweisbar zugestimmt? -/
  zugestimmt : Wertung

/-- Die Ausnahme: keine Rechte berührt oder Zustimmung. -/
def ausnahme (v : Vorhaben) : Wertung :=
  oder (nicht v.rechteBeruehrt) v.zugestimmt

/-- Bewilligungspflicht nach der früheren Fassung: Die Ausnahme gibt es nur für die Umgestaltung. -/
def pflichtBis2025 (v : Vorhaben) : Wertung :=
  match v.art with
  | .bau => ja
  | .umgestaltung => nicht (ausnahme v)

/-- Bewilligungspflicht seit 2026: Die Ausnahme gilt für Bau und Umgestaltung. -/
def pflichtSeit2026 (v : Vorhaben) : Wertung :=
  nicht (ausnahme v)

/-- § 12 Abs 1: Braucht das Vorhaben eine Bewilligung? `ja`, `nein` oder `offen`. `none`: keine öffentliche Straße (das Gesetz sagt
    für diese Frage nichts) oder Antrag vor 2015. Am 1. 1. 2026 antwortet das Modell nur, wenn beide Fassungen dasselbe sagen.

    @key 20000791/p12/abs1 -/
def bewilligungNoetig (antrag : Datum) (v : Vorhaben) : Option Wertung :=
  if !v.oeffentlich then none
  else match rechtslage antrag with
    | .nichtModelliert => none
    | .bis2025 => some (pflichtBis2025 v)
    | .seit2026 => some (pflichtSeit2026 v)
    | .offen => some (if pflichtBis2025 v = pflichtSeit2026 v then pflichtSeit2026 v else Wertung.offen)

/-! ## Unterlagen (§ 12 Abs 2) -/

/-- Die fünf Planunterlagen des § 12 Abs 2 Z 1 bis 5. -/
structure Unterlagen where
  lageplan : Bool
  laengenprofil : Bool
  querprofile : Bool
  /-- Gibt es Bauwerke, die nicht unmittelbar dem Verkehr dienen (§ 4 Z 2)? -/
  nebenbauwerke : Bool
  /-- Liegt für sie der Lageplan mit Höhenkoten samt Schnitten vor? -/
  nebenbauwerkePlan : Bool
  baubeschreibung : Bool

/-- § 12 Abs 2: Fehlt eine der genannten Unterlagen, sind die Unterlagen nicht vollständig. Sind alle da, bleibt die Vollständigkeit
    offen, weil die Liste nur „insbesonders“ nennt. Die Maßstäbe prüft das Modell nicht.

    @key 20000791/p12/abs2 -/
def unterlagenVollstaendig (u : Unterlagen) : Wertung :=
  if u.lageplan && u.laengenprofil && u.querprofile && u.baubeschreibung && (!u.nebenbauwerke || u.nebenbauwerkePlan) then
    Wertung.offen
  else nein

/-! ## Verständigung ohne Verhandlung (§ 12 Abs 3 und 4) -/

/-- § 12 Abs 3: Der Anschlag im Hausflur darf die Verständigung nur in Wohngebäuden mit mehr als vier Wohnungen ersetzen.

    @key 20000791/p12/abs3 -/
def anschlagZulaessig (wohnungen : Nat) : Bool :=
  decide (4 < wohnungen)

/-- § 12 Abs 3: Der Anschlag wirkt wie die persönliche Verständigung, wenn er zulässig ist, mit dem Datum des Anbringens versehen ist,
    an einer den Hausbewohnern zugänglichen Stelle hängt und die Verständigung gleichzeitig an der Amtstafel oder auf der Homepage
    kundgemacht wird. Lesart: Fehlt eines davon, wirkt er nicht. -/
def anschlagWirkt (wohnungen : Nat) (mitDatum zugaenglicheStelle gleichzeitigKundgemacht : Bool) : Bool :=
  anschlagZulaessig wohnungen && mitDatum && zugaenglicheStelle && gleichzeitigKundgemacht

/-- Die zwei Wochen in Tagen. -/
def einwendungsTage : Nat := 14

/-- Ende der Einwendungsfrist: zwei Wochen nach der Zustellung der Verständigung, nach der Regel `r` verschoben. -/
def einwendungsEnde (r : Regel) (k : Fristkalender) (zustellung : Datum) : Ende :=
  r.ende k (zustellung.toTag + einwendungsTage)

/-- § 12 Abs 3: Ist die Parteistellung am Stichtag erloschen, weil Einwendungen fehlen? `ja`, `nein` oder `offen`. `einwendung` ist
    der Tag, an dem die schriftlichen Einwendungen bei der Behörde einlangen. `postAufgabe` ist der Tag der Übergabe an einen
    Zustelldienst (Post) oder der elektronischen Absendung an die Behörde, `none` bei persönlicher Abgabe: Der Postlauf wird nach
    § 33 Abs 3 AVG nicht in die Frist eingerechnet, die Aufgabe in der Frist genügt (Lesart: Die Einwendungsfrist ist
    verfahrensrechtlich). Ist rechtzeitig Aufgegebenes am Stichtag noch nicht eingelangt, ist die Folge `offen`.
    `verhandlung`: es wird mündlich verhandelt, `hinweisAufVerlust`:
    die Aufforderung enthielt den ausdrücklichen Hinweis auf den Verlust der Parteistellung. Ohne diesen Hinweis sagt der Text die Folge
    nicht (`offen`, Lesart); rechtzeitige Einwendungen erhalten die Parteistellung in jedem Fall. `none`: Verhandlung,
    Antrag nicht nach der Fassung seit 2026, oder Stichtag vor der Zustellung.

    @key 20000791/p12/abs3
    @key 20000791/p12/abs4 -/
def parteistellungErloschen (r : Regel) (k : Fristkalender) (antrag zustellung stichtag : Datum) (einwendung postAufgabe : Option Datum)
    (verhandlung hinweisAufVerlust : Bool) : Option Wertung :=
  if verhandlung || rechtslage antrag != .seit2026 || Datum.lt stichtag zustellung then none
  else
    let e := einwendungsEnde r k zustellung
    let verlust : Wertung := match einwendung.filter (fun d => d.toTag ≤ stichtag.toTag) with
      | some d => nicht (e.rechtzeitig (match postAufgabe with | some a => min a.toTag d.toTag | none => d.toTag))
      | none =>
        let unterwegs := postAufgabe.any (fun a => decide (a.toTag ≤ stichtag.toTag) && e.rechtzeitig a.toTag != nein)
        if stichtag.toTag ≤ e.frueh then nein else if unterwegs then Wertung.offen
        else if e.spaet < stichtag.toTag then ja else Wertung.offen
    some (if hinweisAufVerlust || verlust == nein then verlust else Wertung.offen)

/-! ## Die Verhandlung (§ 12 Abs 3 alt, Abs 4 und 5) -/

/-- Verlangt das Gesetz eine mündliche Verhandlung? Bis 2025 ja (§ 12 Abs 3 alt), seit 2026 nicht. Andere Vorschriften (AVG) prüft
    das Modell nicht. -/
def verhandlungPflicht (antrag : Datum) : Option Wertung :=
  match rechtslage antrag with
  | .bis2025 => some ja
  | .seit2026 => some nein
  | .offen => some Wertung.offen
  | .nichtModelliert => none

/-- Wer zur Verhandlung geladen wird (§ 12 Abs 4 Z 1 bis 7). -/
inductive Eingeladene where
  | partei
  | sachverstaendiger
  | gemeinde
  | planverfasser
  | leitungsberechtigte (anlagenKoennenBetroffenSein : Bool)
  | behoerde
  | umweltanwaltschaft (vorhabenDesLandes : Bool)
  deriving DecidableEq, Repr

/-- § 12 Abs 4: Muss zur Verhandlung geladen werden? Die Leitungsberechtigten nur, wenn ihre Anlagen betroffen sein können, die
    Umweltanwaltschaft nur bei Vorhaben des Landes.

    @key 20000791/p12/abs4 -/
def zuLaden : Eingeladene → Bool
  | .leitungsberechtigte b => b
  | .umweltanwaltschaft l => l
  | _ => true

/-- § 12 Abs 5: Wurde die Verhandlung mindestens zwei Wochen vor dem Verhandlungstag kundgemacht? Fällt das Ende auf einen freien Tag,
    ist offen, ob der vorangehende Werktag gilt (Lesart, weil eine Handlung daran hängt).

    `none`: ein Tag vor 2015.

    @key 20000791/p12/abs5/satz1 -/
def kundmachungRechtzeitig (k : Fristkalender) (kundmachung verhandlung : Datum) : Option Wertung :=
  if Datum.lt kundmachung ⟨2015, 1, 1⟩ || Datum.lt verhandlung ⟨2015, 1, 1⟩ then none
  else some ((Fristfunktion.rueckwaertsBehoerde.ende k (verhandlung.toTag - einwendungsTage)).rechtzeitig kundmachung.toTag)

/-- § 12 Abs 5 Satz 2 und 3: Die Planunterlagen liegen während dieser Zeit im Gemeindeamt auf, und die Kundmachung weist darauf hin.

    @key 20000791/p12/abs5/satz2-3 -/
def auflageEingehalten (unterlagenAufgelegt hinweisInKundmachung : Bool) : Bool :=
  unterlagenAufgelegt && hinweisInKundmachung

/-! ## Der Bescheid (§ 12 Abs 6) -/

/-- Ausgang des Bewilligungsantrags. -/
inductive Bescheid where
  | bewilligen
  | bewilligenMitAuflagen
  | abweisen
  | offen
  deriving DecidableEq, Repr

/-- § 12 Abs 6: Widerspruch zu den §§ 9, 12a oder 13 Abs 2 führt nur dann zur Abweisung, wenn Auflagen ihn nicht beseitigen können.
    Ohne Widerspruch wird bewilligt (Anwendung). Die Ausnahme von der Bewilligungspflicht ist `bewilligungNoetig`.

    @key 20000791/p12/abs6 -/
def bescheid (widerspruch durchAuflagenBeseitigbar : Wertung) : Bescheid :=
  match widerspruch, durchAuflagenBeseitigbar with
  | nein, _ => .bewilligen
  | ja, ja => .bewilligenMitAuflagen
  | ja, nein => .abweisen
  | _, _ => .offen

/-! ## Öffentliches Interesse (§ 12a Abs 2) -/

/-- Die Beispiele des § 12a Abs 2. -/
structure Interesse where
  sicherheitOderFluessigkeit : Wertung
  verkehrsverhaeltnisseVerbessert : Wertung
  zeitaufwandVermieden : Wertung
  /-- Verkehrsbedürfnis ist vorhersehbar. -/
  verkehrsbeduerfnis : Wertung
  /-- Übergeordneter Bedarf ist vorhersehbar (nur bei Vorhaben des Landes von Belang). -/
  uebergeordneterBedarf : Wertung
  vorhabenDesLandes : Bool

/-- § 12a Abs 2: Liegt das Vorhaben im öffentlichen Interesse? Ein erfülltes Beispiel genügt; sonst offen, nie nein. Der übergeordnete
    Bedarf zählt nur für Vorhaben des Landes.

    @key 20000791/p12a/abs2 -/
def oeffentlichesInteresse (i : Interesse) : Wertung :=
  if i.sicherheitOderFluessigkeit = ja || i.verkehrsverhaeltnisseVerbessert = ja || i.zeitaufwandVermieden = ja
      || i.verkehrsbeduerfnis = ja || (i.vorhabenDesLandes && i.uebergeordneterBedarf = ja) then ja
  else Wertung.offen

/-! ## Parteien (§ 13) -/

/-- Die drei subjektiv-öffentlichen Rechte des § 13 Abs 2. -/
structure Rechte where
  /-- Sind Standsicherheit oder Trockenheit der Bauwerke berührt? -/
  standsicherheitTrockenheit : Wertung
  /-- Ist die ausreichende Belichtung der Hauptfenster zulässiger Gebäude berührt? -/
  belichtung : Wertung
  /-- Ist ein bestehender Zugang oder eine bestehende Zufahrt berührt? -/
  zugangBeruehrt : Wertung
  /-- Besteht eine zumutbare andere Zugangs- oder Zufahrtsmöglichkeit, die der bisherigen annähernd entspricht (VwGH
      Ra 2016/06/0055)? -/
  zumutbarerAndererZugang : Wertung

/-- § 13 Abs 2: Ist eines der Rechte berührt? Der Zugang zählt nur, wenn es keinen anderen zumutbaren gibt (VwGH Ra 2016/06/0055).

    @key 20000791/p13/abs2 -/
def rechtBeruehrt (r : Rechte) : Wertung :=
  oder r.standsicherheitTrockenheit (oder r.belichtung (und r.zugangBeruehrt (nicht r.zumutbarerAndererZugang)))

/-- Die Lage eines Nachbargrundstücks (§ 13 Abs 1 Z 3). -/
structure Nachbar where
  eigentuemer : Bool
  unmittelbarAngrenzend : Bool
  /-- Nur durch Flächen getrennt, die bei Einreichung rechtmäßig als Zugang oder Zufahrt von der öffentlichen Straße dienen? -/
  nurDurchZufahrtGetrennt : Bool
  rechte : Rechte

/-- § 13 Abs 1 Z 3: Nachbar ist der Eigentümer eines unmittelbar oder über Zufahrtsflächen angrenzenden Grundstücks. -/
def istNachbar (n : Nachbar) : Bool :=
  n.eigentuemer && (n.unmittelbarAngrenzend || n.nurDurchZufahrtGetrennt)

/-- § 13 Abs 1 Schlussteil: Nachbarn sind nur Partei, wenn eines ihrer Rechte berührt ist. -/
def nachbarPartei (n : Nachbar) : Wertung :=
  und (ofBool (istNachbar n)) (rechtBeruehrt n.rechte)

/-- Die Gruppen des § 13 Abs 1. -/
inductive Stellung where
  | antragsteller
  /-- Eigentümer oder sonstige dinglich Berechtigte der Grundstücke der Baumaßnahmen. -/
  | dinglichBerechtigtAmBaugrund
  | nachbar (n : Nachbar)
  | anschlussStrassenerhalter
  | beitragsgemeinschaftsMitglied
  /-- Alle anderen, etwa Mieter eines Nachbarhauses. -/
  | sonstige

/-- § 13 Abs 1: Hat die Person Parteistellung? Sonstige: nein (die Aufzählung nennt sie nicht).

    @key 20000791/p13/abs1 -/
def parteistellung : Stellung → Wertung
  | .antragsteller => ja
  | .dinglichBerechtigtAmBaugrund => ja
  | .nachbar n => nachbarPartei n
  | .anschlussStrassenerhalter => ja
  | .beitragsgemeinschaftsMitglied => ja
  | .sonstige => nein

/-! ## Sätze -/

/-- **Seit 2026 ist auch ein Neubau ausgenommen, davor nur die Umgestaltung.** Ein Neubau, der keine Rechte berührt, braucht nach
    der früheren Fassung eine Bewilligung, nach der neuen nicht. -/
theorem noe_neubau_ohne_bewilligung_erst_seit_2026 (z : Wertung) :
    bewilligungNoetig ⟨2025, 6, 1⟩ ⟨.bau, true, nein, z⟩ = some ja ∧
      bewilligungNoetig ⟨2026, 6, 1⟩ ⟨.bau, true, nein, z⟩ = some nein := by
  cases z <;> decide

/-- Für die Umgestaltung sagen die Pflicht bis 2025 und die Pflicht seit 2026 dasselbe. -/
theorem noe_umgestaltung_gleich (v : Vorhaben) (h : v.art = .umgestaltung) : pflichtBis2025 v = pflichtSeit2026 v := by
  simp [pflichtBis2025, pflichtSeit2026, h]

/-- Berührt das Vorhaben Rechte und fehlt die Zustimmung, ist die Bewilligung in beiden Fassungen nötig. -/
theorem noe_beruehrt_ohne_zustimmung_bewilligung (v : Vorhaben) (hr : v.rechteBeruehrt = ja) (hz : v.zugestimmt = nein) :
    pflichtBis2025 v = ja ∧ pflichtSeit2026 v = ja := by
  have h : ausnahme v = nein := by simp [ausnahme, hr, hz, nicht, oder]
  cases v with | mk a o r z => cases a <;> simp [pflichtBis2025, pflichtSeit2026, h, nicht]

/-- Die Antragsgrenze: 31. 12. 2025 alt, 1. 1. 2026 offen, 2. 1. 2026 neu. -/
theorem noe_rechtslage_grenzen :
    rechtslage ⟨2014, 12, 31⟩ = .nichtModelliert ∧ rechtslage ⟨2015, 1, 1⟩ = .bis2025 ∧ rechtslage ⟨2025, 12, 31⟩ = .bis2025 ∧
      rechtslage ⟨2026, 1, 1⟩ = .offen ∧ rechtslage ⟨2026, 1, 2⟩ = .seit2026 := by
  decide

-- Am 1. 1. 2026 ist nur der Neubau ohne Rechtsberührung offen, die Umgestaltung nicht.
example : bewilligungNoetig ⟨2026, 1, 1⟩ ⟨.bau, true, nein, nein⟩ = some Wertung.offen := by decide
example : bewilligungNoetig ⟨2026, 1, 1⟩ ⟨.umgestaltung, true, nein, nein⟩ = some nein := by decide
example : bewilligungNoetig ⟨2026, 6, 1⟩ ⟨.bau, false, nein, nein⟩ = none := by decide
example : bewilligungNoetig ⟨2026, 6, 1⟩ ⟨.bau, true, ja, ja⟩ = some nein := by decide
example : bewilligungNoetig ⟨2014, 6, 1⟩ ⟨.bau, true, ja, nein⟩ = none := by decide

-- Ohne Unterlagen nicht vollständig; mit allen offen.
example : unterlagenVollstaendig ⟨true, true, true, false, false, true⟩ = Wertung.offen := by decide
example : unterlagenVollstaendig ⟨true, true, true, true, false, true⟩ = nein := by decide
example : unterlagenVollstaendig ⟨false, true, true, false, false, true⟩ = nein := by decide

/-- Der Anschlag ersetzt die Verständigung ab fünf Wohnungen und nur mit Datum, zugänglicher Stelle und Kundmachung. -/
theorem noe_anschlag_ab_fuenf_wohnungen :
    anschlagZulaessig 4 = false ∧ anschlagZulaessig 5 = true ∧ anschlagWirkt 5 true true true = true ∧ anschlagWirkt 5 false true true = false
      ∧ anschlagWirkt 5 true false true = false ∧ anschlagWirkt 5 true true false = false := by
  decide

/-- Kalender der Beispiele mit den Feiertagen des ARG (§ 33 Abs 2 AVG zählt sie als freie Tage). -/
def beispielKalender : Fristkalender := AustrianLawLean.Grundlagen.Fristende.argKalender

/-- **Zwei Wochen für Einwendungen.** Zustellung am Montag, 1. 6. 2026: Am 15. 6. 2026 ist die Parteistellung noch nicht erloschen,
    am 16. 6. 2026 schon. -/
theorem noe_einwendungen_zwei_wochen :
    parteistellungErloschen .avg33 beispielKalender ⟨2026, 3, 1⟩ ⟨2026, 6, 1⟩ ⟨2026, 6, 15⟩ none none false true = some nein ∧
      parteistellungErloschen .avg33 beispielKalender ⟨2026, 3, 1⟩ ⟨2026, 6, 1⟩ ⟨2026, 6, 16⟩ none none false true = some ja := by
  decide

-- Rechtzeitige Einwendungen erhalten die Parteistellung, verspätete nicht.
example : parteistellungErloschen .avg33 beispielKalender ⟨2026, 3, 1⟩ ⟨2026, 6, 1⟩ ⟨2026, 7, 1⟩ (some ⟨2026, 6, 15⟩) none false true = some nein := by
  decide
example : parteistellungErloschen .avg33 beispielKalender ⟨2026, 3, 1⟩ ⟨2026, 6, 1⟩ ⟨2026, 7, 1⟩ (some ⟨2026, 6, 16⟩) none false true = some ja := by
  decide
-- Zustellung am Samstag, 6. 6. 2026: Das Ende (20. 6., Samstag) rückt auf Montag, 22. 6.
example : parteistellungErloschen .avg33 beispielKalender ⟨2026, 3, 1⟩ ⟨2026, 6, 6⟩ ⟨2026, 6, 22⟩ none none false true = some nein := by decide
example : parteistellungErloschen .avg33 beispielKalender ⟨2026, 3, 1⟩ ⟨2026, 6, 6⟩ ⟨2026, 6, 23⟩ none none false true = some ja := by decide
-- Ohne den Hinweis auf den Verlust ist der Verlust offen; rechtzeitige Einwendungen erhalten die Parteistellung trotzdem.
example : parteistellungErloschen .avg33 beispielKalender ⟨2026, 3, 1⟩ ⟨2026, 6, 1⟩ ⟨2026, 7, 1⟩ none none false false = some Wertung.offen := by
  decide
example : parteistellungErloschen .avg33 beispielKalender ⟨2026, 3, 1⟩ ⟨2026, 6, 1⟩ ⟨2026, 7, 1⟩ (some ⟨2026, 6, 15⟩) none false false =
    some nein := by
  decide
-- Feiertag am Ende: Zustellung am 21. Mai 2026, der 4. Juni ist Fronleichnam, die Frist endet am 5. Juni.
example : parteistellungErloschen .avg33 beispielKalender ⟨2026, 3, 1⟩ ⟨2026, 5, 21⟩ ⟨2026, 6, 5⟩ none none false true = some nein ∧
    parteistellungErloschen .avg33 beispielKalender ⟨2026, 3, 1⟩ ⟨2026, 5, 21⟩ ⟨2026, 6, 6⟩ none none false true = some ja := by
  decide
-- 24. Dezember und die Feiertage danach: Zustellung am 10. Dezember 2026, die Frist endet am 28. Dezember.
example : parteistellungErloschen .avg33 beispielKalender ⟨2026, 3, 1⟩ ⟨2026, 12, 10⟩ ⟨2026, 12, 28⟩ none none false true = some nein ∧
    parteistellungErloschen .avg33 beispielKalender ⟨2026, 3, 1⟩ ⟨2026, 12, 10⟩ ⟨2026, 12, 29⟩ none none false true = some ja := by
  decide

-- Am Tag der Zustellung noch Partei; Einwendungen, die am Stichtag einlangen, zählen schon.
example : parteistellungErloschen .avg33 beispielKalender ⟨2026, 3, 1⟩ ⟨2026, 6, 1⟩ ⟨2026, 6, 1⟩ none none false true = some nein ∧
    parteistellungErloschen .avg33 beispielKalender ⟨2026, 3, 1⟩ ⟨2026, 6, 1⟩ ⟨2026, 6, 18⟩ (some ⟨2026, 6, 18⟩) (some ⟨2026, 6, 15⟩)
      false true = some nein := by
  decide +kernel
-- Fällt das rechnerische Ende auf den Karfreitag (26. März 2027) und gilt die Regel des Europäischen Fristenübereinkommens,
-- ist zwischen dem frühesten und dem spätesten Ende (30. März) offen.
example : parteistellungErloschen .art5 beispielKalender ⟨2026, 3, 1⟩ ⟨2027, 3, 12⟩ ⟨2027, 3, 29⟩ none none false true = some Wertung.offen ∧
    parteistellungErloschen .art5 beispielKalender ⟨2026, 3, 1⟩ ⟨2027, 3, 12⟩ ⟨2027, 3, 30⟩ none none false true = some Wertung.offen ∧
    parteistellungErloschen .art5 beispielKalender ⟨2026, 3, 1⟩ ⟨2027, 3, 12⟩ ⟨2027, 3, 31⟩ none none false true = some ja := by
  decide +kernel

/-- **Die Aufgabe zur Post in der Frist genügt** (§ 33 Abs 3 AVG): Zustellung am 1. Juni 2026, Aufgabe am 15. Juni, Einlangen am
    18. Juni wahrt die Parteistellung; eine Aufgabe am 16. Juni nicht. Vor dem Einlangen ist das Ergebnis offen. -/
theorem noe_einwendungen_postlauf :
    parteistellungErloschen .avg33 beispielKalender ⟨2026, 3, 1⟩ ⟨2026, 6, 1⟩ ⟨2026, 7, 1⟩ (some ⟨2026, 6, 18⟩) (some ⟨2026, 6, 15⟩)
        false true = some nein ∧
      parteistellungErloschen .avg33 beispielKalender ⟨2026, 3, 1⟩ ⟨2026, 6, 1⟩ ⟨2026, 7, 1⟩ (some ⟨2026, 6, 18⟩) (some ⟨2026, 6, 16⟩)
        false true = some ja ∧
      parteistellungErloschen .avg33 beispielKalender ⟨2026, 3, 1⟩ ⟨2026, 6, 1⟩ ⟨2026, 6, 17⟩ (some ⟨2026, 6, 18⟩) (some ⟨2026, 6, 15⟩)
        false true = some Wertung.offen ∧
      parteistellungErloschen .avg33 beispielKalender ⟨2026, 3, 1⟩ ⟨2026, 6, 1⟩ ⟨2026, 6, 17⟩ none (some ⟨2026, 6, 16⟩)
        false true = some ja ∧
      parteistellungErloschen .avg33 beispielKalender ⟨2026, 3, 1⟩ ⟨2026, 6, 1⟩ ⟨2026, 6, 15⟩ none (some ⟨2026, 6, 15⟩)
        false true = some nein := by
  decide +kernel

-- Mit Verhandlung und nach alter Fassung sagt das Modell nichts.
example : parteistellungErloschen .avg33 beispielKalender ⟨2026, 3, 1⟩ ⟨2026, 6, 1⟩ ⟨2026, 7, 1⟩ none none true true = none := by decide
example : parteistellungErloschen .avg33 beispielKalender ⟨2025, 3, 1⟩ ⟨2026, 6, 1⟩ ⟨2026, 7, 1⟩ none none false true = none := by decide

/-- Bis 2025 war die Verhandlung Pflicht, seit 2026 nicht mehr. -/
theorem noe_verhandlung_seit_2026_frei :
    verhandlungPflicht ⟨2025, 12, 31⟩ = some ja ∧ verhandlungPflicht ⟨2026, 1, 2⟩ = some nein := by
  decide

example : zuLaden (.umweltanwaltschaft false) = false ∧ zuLaden (.umweltanwaltschaft true) = true
    ∧ zuLaden (.leitungsberechtigte false) = false ∧ zuLaden .gemeinde = true := by decide

-- Verhandlung am Montag, 15. 6. 2026: Kundmachung bis Montag, 1. 6.
example : kundmachungRechtzeitig beispielKalender ⟨2026, 6, 1⟩ ⟨2026, 6, 15⟩ = some ja := by decide
example : kundmachungRechtzeitig beispielKalender ⟨2026, 6, 2⟩ ⟨2026, 6, 15⟩ = some nein := by decide
-- Verhandlung am Samstag, 20. 6. 2026: Der rechnerische Tag ist der Samstag, 6. 6.; der Freitag davor ist rechtzeitig, der Samstag offen.
example : kundmachungRechtzeitig beispielKalender ⟨2026, 6, 5⟩ ⟨2026, 6, 20⟩ = some ja := by decide
example : kundmachungRechtzeitig beispielKalender ⟨2026, 6, 6⟩ ⟨2026, 6, 20⟩ = some Wertung.offen := by decide
example : kundmachungRechtzeitig beispielKalender ⟨2026, 6, 7⟩ ⟨2026, 6, 20⟩ = some nein := by decide

example : kundmachungRechtzeitig beispielKalender ⟨2014, 6, 1⟩ ⟨2014, 7, 1⟩ = none := by decide
example : auflageEingehalten true true = true ∧ auflageEingehalten true false = false := by decide

/-- Abgewiesen wird nur bei feststehendem, durch Auflagen nicht behebbarem Widerspruch. -/
theorem noe_abweisung_gdw (w a : Wertung) : bescheid w a = .abweisen ↔ w = ja ∧ a = nein := by
  cases w <;> cases a <;> decide

example : bescheid nein Wertung.offen = .bewilligen := by decide
example : bescheid ja ja = .bewilligenMitAuflagen := by decide
example : bescheid ja Wertung.offen = .offen := by decide

/-- **Das öffentliche Interesse wird nie verneint**, weil § 12a Abs 2 nur Beispiele nennt. -/
theorem noe_interesse_nie_nein (i : Interesse) : oeffentlichesInteresse i ≠ nein := by
  unfold oeffentlichesInteresse
  split <;> simp

example : oeffentlichesInteresse ⟨ja, nein, nein, nein, nein, false⟩ = ja := by decide
example : oeffentlichesInteresse ⟨nein, nein, nein, nein, ja, false⟩ = Wertung.offen := by decide
example : oeffentlichesInteresse ⟨nein, nein, nein, nein, ja, true⟩ = ja := by decide

/-- **Angrenzen allein genügt nicht:** Ist kein Recht berührt, ist der Nachbar keine Partei. -/
theorem noe_nachbar_ohne_recht_nicht_partei (n : Nachbar) (h : rechtBeruehrt n.rechte = nein) :
    parteistellung (.nachbar n) = nein := by
  cases hb : istNachbar n <;> simp [parteistellung, nachbarPartei, h, hb, und, ofBool]

/-- **Rechtsprechungssatz** (VwGH Ra 2016/06/0055, ECLI:AT:VWGH:2018:RA2016060055.L01): Die Zufahrt zählt nur, wenn keine zumutbare,
    der bisherigen annähernd entsprechende andere besteht; eine bequemere schuldet das Gesetz nicht. -/
theorem noe_zumutbare_zufahrt_reicht (b : Wertung) :
    rechtBeruehrt ⟨nein, nein, b, ja⟩ = nein ∧ rechtBeruehrt ⟨nein, nein, ja, nein⟩ = ja := by
  cases b <;> decide

example : parteistellung (.nachbar ⟨true, true, false, ⟨ja, nein, nein, ja⟩⟩) = ja := by decide
example : parteistellung (.nachbar ⟨true, false, true, ⟨nein, ja, nein, ja⟩⟩) = ja := by decide
example : parteistellung (.nachbar ⟨true, false, false, ⟨ja, ja, ja, nein⟩⟩) = nein := by decide
example : parteistellung (.nachbar ⟨false, true, false, ⟨ja, ja, ja, nein⟩⟩) = nein := by decide
example : parteistellung .sonstige = nein ∧ parteistellung .dinglichBerechtigtAmBaugrund = ja := by decide

end AustrianLawLean.NOeStrG.Bewilligung
