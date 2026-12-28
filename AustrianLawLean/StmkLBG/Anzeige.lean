import AustrianLawLean.StmkLBG.Grab

/-!
# Steiermärkisches Leichenbestattungsgesetz 2010: Todesfallsanzeige, Totenbeschau und Obduktionsraum (StLBG)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Steiermärkisches Leichenbestattungsgesetz 2010, LGBl. Nr. 78/2010, Gesetzesnummer 20000024, Fassung vom
28. Dezember 2026, CC BY 4.0. Fassung: § 4 (`LST40000205`), § 5 (`LST40000206`), § 7 (`LST40000208`), § 10 (`LST40022812`),
§ 11 (`LST40000212`), § 12 (`LST40014879`), § 13 (`LST40000214`), § 14 (`LST40014880`), § 15 (`LST40000216`).

**§ 4 Abs 1** (Auszug): „Jeder Todesfall ist unverzüglich der Gemeinde anzuzeigen, in der sich der Todesfall ereignet hat
oder die Leiche aufgefunden worden ist.“

**§ 4 Abs 3 lit a** (Auszug): „die Anzeigepflicht besteht für jede dieser Personen nur insoweit, als eine in der
Reihenfolge früher genannte Person nicht vorhanden ist oder zur unverzüglichen Anzeigeerstattung nicht in der Lage ist;“

**§ 4 Abs 4:** „Bei Totgeburten und Fehlgeburten obliegt die Anzeige der beigezogenen Ärztin/dem beigezogenen Arzt bzw.
der beigezogenen Hebamme ohne Rücksicht darauf, ob die Anzeige bereits von einer anderen Person erstattet wurde oder
hätte erstattet werden sollen.“

**§ 5 Abs 1** (Auszug): „Der Behandlungsschein muss alle für die Feststellung der Todesursache erforderlichen Angaben
enthalten, insbesondere die Angabe der Grundkrankheit samt Behandlungsverlauf und die von der behandelnden Ärztin/vom
behandelnden Arzt angenommene unmittelbare Todesursache.“

**§ 7 Abs 2:** „Die Totenbeschau hat an der entkleideten Leiche zu erfolgen. Hievon kann nur dann abgesehen werden, wenn
keinerlei Zweifel am Eintritt des Todes und an der Todesursache bestehen.“

**§ 10 Abs 2** (Auszug): „Die Totenbeschauprotokolle sind monatlich der Gemeinde zur Aufbewahrung zu übergeben und von
dieser mindestens 10 Jahre aufzubewahren.“

**§ 11 Abs 3:** „Totenbeschaupapiere können von der Bestatterin/vom Bestatter nach Angaben der Totenbeschauerin/des
Totenbeschauers ausgefüllt werden, müssen aber von der Totenbeschauerin/vom Totenbeschauer eigenhändig unterschrieben
werden.“

**§ 12 Abs 3** (Auszug): „Die Bezirksverwaltungsbehörde hat die Obduktion einer Leiche anzuordnen, wenn dies zur
Feststellung der Ursache des Todes und der Krankheit des Verstorbenen aus Gründen der öffentlichen Gesundheitsvorsorge
notwendig ist und diese Feststellung auf andere Weise nicht erreicht werden kann.“

**§ 13 Abs 2** (Auszug): „Ist im Gemeindegebiet ein geeigneter Obduktionsraum nicht vorhanden, so hat sie die Kosten der
Überführung der Leiche in den gemäß § 40 Abs. 3 bereitgestellten Obduktionsraum zu tragen.“

**§ 15:** „Die Bestimmungen über Obduktionen gelten auch dann, wenn keine vollständige Obduktion vorgenommen wird, sondern
nur einzelne Körperhöhlen eröffnet oder operative Eingriffe an der Leiche durchgeführt werden.“

## Geltungsbeginn

Das Gesetz gilt seit 17. September 2010 (§ 46). Jede Funktion sagt für Tage davor nichts (`none`). § 10 Abs 1 gilt in
der heutigen Fassung seit 10. Juli 2018 (die frühere Fassung `LST40000211` hat in Abs 2 dieselbe Frist), § 14 in der
heutigen Fassung seit 1. Jänner 2014 (davor `LST40000215`: ‚gerichtliche oder sanitätspolizeiliche‘ Obduktion statt
‚sanitätsbehördlich‘ oder gerichtlich angeordnet; `unterbrechen` rechnet in beiden Fassungen gleich). § 12 Abs 3 war nicht
Gegenstand der Novelle LGBl. Nr. 87/2013 (§ 46a Abs 1 nennt nur § 12 Abs 1) und wird seit dem 17. September 2010 gerechnet.

## Lesarten

* § 4 Abs 3 lit a: Die vier Glieder der Aufzählung (Angehörige im gemeinsamen Haushalt, andere Wohnungsgenossen oder
  Pflegepersonen, Wohnungsinhaberin, Hausbesitzerin bzw. Hausverwalterin) sind vier Stufen. Mehrere Personen einer Stufe
  sind nebeneinander anzeigepflichtig.
* § 4 Abs 4 kommt zu Abs 3 hinzu (‚ohne Rücksicht darauf‘); ob die anderen Personen bei Totgeburt selbst anzeigen müssen,
  lässt das Modell bei Abs 3.
* § 5 Abs 1: Die ‚insbesondere‘ genannten Angaben sind notwendig; dass alle erforderlichen Angaben darin stehen, ist eine
  eigene Wertung.
* § 10 Abs 2: Die zehn Jahre beginnen mit einem Tag, den das Gesetz nicht nennt (Eingabe); sie enden mit dem gleich
  bezifferten Tag zehn Jahre danach (§ 902 Abs 2 ABGB, als Lesart), den 29. Februar nimmt der letzte Februartag auf.

## Befunde

* **Die Totgeburt zeigt die Ärztin oder Hebamme an, auch wenn schon angezeigt wurde
  (`totgeburt_aerztin_immer`, ausgewiesen).**
* **Kann eine Person aus dem Haushalt unverzüglich anzeigen, muss es bei einem Tod am Wohnsitz die Wohnungsinhaberin nicht (`rang_nach_frueherem`).**

## Rechtsprechung

Zu diesen Bestimmungen keine einschlägige Entscheidung gefunden: Wortsuche am 28. Dezember 2026 bei VwGH und LVwG nach
‚Leichenbestattungsgesetz‘ (ab 2014 zwei Treffer, beide LVwG Tirol; zur Norm Stmk keine).

## Nicht modelliert

* § 5 Abs 1 Satz 1, § 5 Abs 2 (Auskünfte; keine Zahl oder Frist), § 7 Abs 1
  (‚ehestmöglich‘, ohne Zahl) und Abs 3 (medizinische Feststellungen).
* § 4 Abs 1: ‚unverzüglich‘, die Zuständigkeit der Gemeinde und die Pflicht von Gemeinde und Polizei, die
  Totenbeschau sofort zu verständigen.
* § 10 Abs 2 Satz 1 (amtliches Formblatt) und die monatliche Übergabe der Protokolle an die Gemeinde (Abs 2 Satz 2; die
  zehnjährige Aufbewahrung ist modelliert), § 11 Abs 1 (Verordnung über die Formblätter).
* § 12 Abs 1 (wer anordnet und wer die Kosten trägt) und § 13 Abs 1, Abs 4 (Raum, Vernähen, Reinigen).

@nicht-modelliert 20000024/p5/abs2: Auskunftspflicht ohne Zahl oder Frist, in diesem Paket nicht modelliert
@nicht-modelliert 20000024/p7/abs1: Beschau ‚ehestmöglich‘, ohne Zahl oder Frist, in diesem Paket nicht modelliert
@nicht-modelliert 20000024/p7/abs3: medizinische Feststellungen, in diesem Paket nicht modelliert
@nicht-modelliert 20000024/p11/abs1: Verordnungsermächtigung für die Formblätter
@nicht-modelliert 20000024/p12/abs1: Zuständigkeit für die Anordnung und Kostentragung, in diesem Paket nicht modelliert
@nicht-modelliert 20000024/p13/abs1: Anforderungen an den Obduktionsraum, in diesem Paket nicht modelliert
@nicht-modelliert 20000024/p13/abs4: Vernähen und Reinigen der Leiche, in diesem Paket nicht modelliert
@nicht-modelliert 20000024/p4/abs1/satz1: Frist ‚unverzüglich‘ und die zuständige Gemeinde werden nicht gerechnet; `zugang` nennt nur die Stelle
@nicht-modelliert 20000024/p4/abs1/satz2: Verständigung der Totenbeschau durch die Gemeinde, ohne Zahl oder Frist
@nicht-modelliert 20000024/p5/abs1/satz1: unverzügliche und unentgeltliche Übermittlung des Behandlungsscheins, in diesem Paket nicht modelliert
@nicht-modelliert 20000024/p10/abs2/satz1: Führung je Gemeinde nach amtlichem Formblatt, in diesem Paket nicht modelliert
@nicht-modelliert 20000024/p10/abs2/satz3: Anmerkung zur Fassung, kein Regelungsgehalt
@nicht-modelliert 20000024/p12/abs2/satz3: Verständigung und Teilnahmerecht bei der Obduktion, in diesem Paket nicht modelliert
@nicht-modelliert 20000024/p13/abs3/satz1: Inhalt der Obduktionsniederschrift, in diesem Paket nicht modelliert
@nicht-modelliert 20000024/p13/abs3/satz2: Fertigung der Niederschrift, in diesem Paket nicht modelliert
@nicht-modelliert 20000024/p13/abs3/satz3: Bekanntgabe der Todesursache nach gerichtlicher oder sanitätspolizeilicher Obduktion, in diesem Paket nicht modelliert
@nicht-modelliert 20000024/p13/abs3/satz4: Abschrift der Niederschrift in den übrigen Fällen, in diesem Paket nicht modelliert
-/

-- Modultabelle: §§ 4, 5, 7, 10, 11, 12, 13, 14, 15 StLBG (Steiermark) | `rang_nach_frueherem`, `protokoll_zehn_jahre`, `totgeburt_aerztin_immer` (ausgewiesen)

namespace AustrianLawLean.StmkLBG.Anzeige

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StmkLBG.Grab (ab inKraft)

/-! ## § 4: Todesfallsanzeige -/

/-- § 4 Abs 3 lit a: die vier Stufen der Anzeigepflichtigen am Wohnsitz. -/
inductive Stufe where
  | angehoerigeImHaushalt
  | wohnungsgenossenOderPflege
  | wohnungsinhaber
  | hausbesitzerOderVerwalter
  deriving DecidableEq, Repr

/-- Reihenfolge der Stufen. -/
def Stufe.rang : Stufe → Nat
  | .angehoerigeImHaushalt => 0
  | .wohnungsgenossenOderPflege => 1
  | .wohnungsinhaber => 2
  | .hausbesitzerOderVerwalter => 3

/-- § 4 Abs 3 lit a: Trifft die Anzeigepflicht eine Person der Stufe `s`? `faehig t`: Eine Person der Stufe `t` ist vorhanden
und zur unverzüglichen Anzeige in der Lage. Ist eine früher genannte Person dazu in der Lage, ist es `nein`. Sonst `ja`,
wenn `faehig s`; ist auch das nicht der Fall, `offen`: Der Text schränkt nur nach den früher genannten Personen ein.
@key 20000024/p4/abs3/lita -/
def pflichtigAmWohnsitz (stichtag : Datum) (faehig : Stufe → Bool) (s : Stufe) : Option Wertung :=
  ab inKraft stichtag <|
    if [Stufe.angehoerigeImHaushalt, .wohnungsgenossenOderPflege, .wohnungsinhaber, .hausbesitzerOderVerwalter].any
        (fun t => decide (t.rang < s.rang) && faehig t) then .nein
    else if faehig s then .ja else .offen

/-- Wo der Tod eingetreten ist. -/
inductive Sterbeort where
  /-- Wohnsitz oder gewöhnlicher Aufenthaltsort. -/
  | wohnsitz
  | anstalt
  | sonst
  deriving DecidableEq, Repr

/-- Wer anzeigen muss. -/
inductive Anzeiger where
  | stufe (s : Stufe)
  | anstaltsleitung
  /-- Wer den Todesfall zuerst bemerkt oder die Leiche auffindet. -/
  | erstfinder
  deriving DecidableEq, Repr

/-- § 4 Abs 3: Muss `a` anzeigen? `faehig` wie bei `pflichtigAmWohnsitz`. Ist am Wohnsitz niemand aus lit a vorhanden oder
fähig, sagt der Text nicht, ob lit c (‚in allen übrigen Fällen‘) eingreift: Für den Erstfinder ist das `offen`.
@key 20000024/p4/abs3 -/
def anzeigepflichtig (stichtag : Datum) (ort : Sterbeort) (faehig : Stufe → Bool) (a : Anzeiger) : Option Wertung :=
  ab inKraft stichtag <|
    match ort, a with
    | .wohnsitz, .stufe s => (pflichtigAmWohnsitz stichtag faehig s).getD .offen
    | .wohnsitz, .erstfinder =>
        if faehig .angehoerigeImHaushalt || faehig .wohnungsgenossenOderPflege || faehig .wohnungsinhaber ||
          faehig .hausbesitzerOderVerwalter then .nein else .offen
    | .anstalt, .anstaltsleitung => .ja
    | .sonst, .erstfinder => .ja
    | _, _ => .nein

/-- § 4 Abs 4: Muss die beigezogene Ärztin, der Arzt oder die Hebamme anzeigen?
@key 20000024/p4/abs4 -/
def beigezogenePflichtig (stichtag : Datum) (totOderFehlgeburt beigezogen _bereitsAngezeigt : Bool) : Option Bool :=
  ab inKraft stichtag (totOderFehlgeburt && beigezogen)

/-- **Satz (ausgewiesen):** § 4 Abs 4 gilt, auch wenn schon eine andere Person angezeigt hat. -/
theorem totgeburt_aerztin_immer (bereits : Bool) :
    beigezogenePflichtig ⟨2026, 3, 1⟩ true true bereits = some true := by cases bereits <;> decide

/-- Die Stelle, bei der angezeigt wird. -/
inductive Stelle where
  | gemeinde
  | totenbeschau
  | bundespolizei
  | bestattungsunternehmen
  deriving DecidableEq, Repr

/-- Was die Anzeige bei der Stelle bewirkt. -/
inductive Zugang where
  | angezeigt
  /-- Das Unternehmen muss die Anzeige sofort weiterleiten (Abs 2). -/
  | weiterzuleiten
  | nichtGenannt
  deriving DecidableEq, Repr

/-- § 4 Abs 1 Satz 1 und 3 und Abs 2: Ist die Stelle vom Gesetz genannt? `aufgefunden`: Es geht um das Auffinden einer Leiche
oder von Leichenteilen. Die Frist (‚unverzüglich‘) und welche Gemeinde zuständig ist, rechnet das nicht.
@key 20000024/p4/abs1/satz3
@key 20000024/p4/abs2 -/
def zugang (stichtag : Datum) (aufgefunden : Bool) (stelle : Stelle) : Option Zugang :=
  ab inKraft stichtag <|
    match stelle with
    | .gemeinde => .angezeigt
    | .totenbeschau => .angezeigt
    | .bundespolizei => if aufgefunden then .angezeigt else .nichtGenannt
    | .bestattungsunternehmen => .weiterzuleiten

/-! ## § 5 und § 7: Behandlungsschein und Beschau -/

/-- § 5 Abs 1 Satz 2 und 3: Enthält der Behandlungsschein das Verlangte? `herzschrittmacherAngegeben`: nach dem Wissen der
behandelnden Ärztin angegeben; `alleErforderlichen`: Wertung, ob auch sonst alles Erforderliche dasteht.
@key 20000024/p5/abs1/satz2
@key 20000024/p5/abs1/satz3 -/
def behandlungsscheinGenuegt (stichtag : Datum) (grundkrankheitSamtVerlauf unmittelbareTodesursache
    herzschrittmacherAngegeben : Bool) (alleErforderlichen : Wertung) : Option Wertung :=
  ab inKraft stichtag
    (Wertung.und (Wertung.ofBool (grundkrankheitSamtVerlauf && unmittelbareTodesursache && herzschrittmacherAngegeben))
      alleErforderlichen)

/-- § 7 Abs 2: Darf von der Beschau an der entkleideten Leiche abgesehen werden? Beide Zweifelsfreiheiten sind verlangt;
‚kann‘ lässt darüber hinaus Ermessen. `ja` heißt nur: Abs 2 steht nicht entgegen.
@key 20000024/p7/abs2 -/
def beschauBekleidetZulaessig (stichtag : Datum) (todZweifelsfrei ursacheZweifelsfrei : Wertung) : Option Wertung :=
  ab inKraft stichtag (Wertung.und todZweifelsfrei ursacheZweifelsfrei)

/-! ## § 10 und § 11: Protokoll und Papiere -/

/-- § 10 Abs 2: Muss die Gemeinde das Totenbeschauprotokoll an diesem Tag noch aufbewahren? `beginn`: Beginn der zehn Jahre
(vom Gesetz nicht genannt). Die monatliche Übergabe an die Gemeinde aus demselben Satz rechnet das nicht.
@key 20000024/p10/abs2/satz2 -/
def protokollAufzubewahren (beginn tag : Datum) : Option Bool :=
  ab inKraft tag (Datum.le tag (Datum.plusJahre beginn 10))

/-- **Satz:** Am gleich bezifferten Tag zehn Jahre später besteht die Pflicht noch, am Folgetag nicht mehr. -/
theorem protokoll_zehn_jahre :
    protokollAufzubewahren ⟨2026, 3, 1⟩ ⟨2036, 3, 1⟩ = some true ∧
    protokollAufzubewahren ⟨2026, 3, 1⟩ ⟨2036, 3, 2⟩ = some false ∧
    protokollAufzubewahren ⟨2028, 2, 29⟩ ⟨2038, 2, 28⟩ = some true ∧
    protokollAufzubewahren ⟨2028, 2, 29⟩ ⟨2038, 3, 1⟩ = some false := by decide +kernel

/-- § 10 Abs 1: Ist das Protokoll richtig geführt? `datenEingetragen`: die Daten des Totenbeschauscheines sind sogleich
eingetragen; `organEntnommen`: Organe oder Organteile wurden zur Transplantation entnommen; `organVermerkt`.
@key 20000024/p10/abs1
Nur Abs 1: Die Form nach Abs 2 Satz 1 (je Gemeinde gesondert, amtliches Formblatt) ist nicht geprüft. -/
def protokollRegelgerecht (stichtag : Datum) (datenEingetragen organEntnommen organVermerkt : Bool) : Option Bool :=
  ab inKraft stichtag (datenEingetragen && (!organEntnommen || organVermerkt))

/-- Welche Gemeinde die Drucksorten zahlt. -/
inductive Kostengemeinde where
  | sterbeort
  | auffindungsort
  deriving DecidableEq, Repr

/-- § 11 Abs 2: Die Gemeinde des Sterbeortes ‚bzw.‘ des Auffindungsortes trägt die Kosten der benötigten Drucksorten; das
Modell liest: der Auffindungsort, wenn der Sterbeort nicht feststeht.
@key 20000024/p11/abs2 -/
def drucksortenKosten (stichtag : Datum) (sterbeortFeststeht : Bool) : Option Kostengemeinde :=
  ab inKraft stichtag (if sterbeortFeststeht then .sterbeort else .auffindungsort)

/-- § 11 Abs 3: Ist das Totenbeschaupapier formgerecht? `vonBestatterAusgefuellt` mit `nachAngaben`: nach Angaben der
Totenbeschauerin; `eigenhaendig`: eigenhändig unterschrieben. Ausgefüllt ohne Angaben ist nicht vorgesehen (`offen`).
Nur Abs 3: Die durch Verordnung festgesetzte Form (Abs 1) ist nicht geprüft.
@key 20000024/p11/abs3 -/
def papierFormgerecht (stichtag : Datum) (vonBestatterAusgefuellt nachAngaben eigenhaendig : Bool) : Option Wertung :=
  ab inKraft stichtag <|
    if !eigenhaendig then .nein
    else if vonBestatterAusgefuellt && !nachAngaben then .offen
    else .ja

/-! ## §§ 12 bis 15: Obduktion -/

/-- § 12 Abs 3: Muss die Bezirksverwaltungsbehörde die Obduktion anordnen?
@key 20000024/p12/abs3 -/
def anordnungPflicht (stichtag : Datum) (notwendigFuerGesundheitsvorsorge andersNichtErreichbar : Wertung) : Option Wertung :=
  ab inKraft stichtag (Wertung.und notwendigFuerGesundheitsvorsorge andersNichtErreichbar)

/-- Wer für die Obduktion aufkommt. -/
structure Obduktionslast where
  /-- Einen geeigneten Raum im Gemeindegebiet unentgeltlich beizustellen. -/
  raum : Bool
  /-- Eine geeignete Hilfskraft unentgeltlich beizustellen. -/
  hilfskraft : Bool
  /-- Kosten der Überführung in den bereitgestellten Obduktionsraum zu tragen. -/
  ueberfuehrungskosten : Bool
  deriving DecidableEq, Repr

/-- § 13 Abs 2: die Last der Gemeinde, in der sich der Todesfall ereignet hat, bei behördlich angeordneter Obduktion.
`raumVorhanden`: ein geeigneter Obduktionsraum im Gemeindegebiet. Fehlt er, treten an die Stelle des Raums die Kosten der
Überführung; die Hilfskraft bleibt. Ohne Anordnung trifft § 13 Abs 2 keine Last (`none`).
@key 20000024/p13/abs2 -/
def gemeindeLast (stichtag : Datum) (behoerdlichAngeordnet raumVorhanden : Bool) : Option Obduktionslast :=
  if behoerdlichAngeordnet then
    ab inKraft stichtag ⟨raumVorhanden, true, !raumVorhanden⟩
  else none

/-- § 14: Ist die Obduktion zu unterbrechen und die Behörde unverzüglich zu verständigen? Nur während der Obduktion;
`gebotenErscheinend`: Feststellungen lassen eine behördliche oder gerichtliche Obduktion geboten erscheinen.
@key 20000024/p14 -/
def unterbrechen (stichtag : Datum) (waehrendDerObduktion : Bool) (gebotenErscheinend : Wertung) : Option Wertung :=
  ab inKraft stichtag (Wertung.und (Wertung.ofBool waehrendDerObduktion) gebotenErscheinend)

/-- Der Eingriff an der Leiche. -/
inductive Eingriff where
  | vollstaendig
  | koerperhoehlenEroeffnet
  | operativerEingriff
  | aeussereBesichtigung
  deriving DecidableEq, Repr

/-- § 15: Gelten die Vorschriften über Obduktionen? Für die äußere Besichtigung sagt § 15 nichts (`offen`).
@key 20000024/p15 -/
def obduktionsrechtGilt (stichtag : Datum) (e : Eingriff) : Option Wertung :=
  ab inKraft stichtag <|
    match e with
    | .vollstaendig | .koerperhoehlenEroeffnet | .operativerEingriff => .ja
    | .aeussereBesichtigung => .offen

/-! ## Sätze -/

/-- **Satz:** Ist eine Person einer früheren Stufe in der Lage anzuzeigen, trifft die spätere Stufe keine Pflicht. -/
theorem rang_nach_frueherem (faehig : Stufe → Bool) (frueher spaeter : Stufe) (h : frueher.rang < spaeter.rang)
    (hf : faehig frueher = true) :
    pflichtigAmWohnsitz ⟨2026, 3, 1⟩ faehig spaeter = some .nein := by
  have hk : Datum.le inKraft ⟨2026, 3, 1⟩ = true := by decide
  unfold pflichtigAmWohnsitz ab
  rw [ite_eq_left hk]
  cases frueher <;> cases spaeter <;> simp [Stufe.rang] at h <;> simp [Stufe.rang, hf]

example : pflichtigAmWohnsitz ⟨2026, 3, 1⟩ (fun _ => true) .wohnungsinhaber = some .nein :=
  rang_nach_frueherem _ .angehoerigeImHaushalt .wohnungsinhaber (by decide) rfl

/-! ## Beispiele -/

/-- Niemand aus dem Haushalt: Die Wohnungsinhaberin ist pflichtig, die Hausbesitzerin nicht. -/
def ohneHaushalt : Stufe → Bool
  | .angehoerigeImHaushalt | .wohnungsgenossenOderPflege => false
  | .wohnungsinhaber | .hausbesitzerOderVerwalter => true

example : pflichtigAmWohnsitz ⟨2026, 3, 1⟩ ohneHaushalt .wohnungsinhaber = some .ja ∧
    pflichtigAmWohnsitz ⟨2026, 3, 1⟩ ohneHaushalt .hausbesitzerOderVerwalter = some .nein ∧
    pflichtigAmWohnsitz ⟨2026, 3, 1⟩ ohneHaushalt .angehoerigeImHaushalt = some .offen := by decide
example : pflichtigAmWohnsitz ⟨2010, 9, 16⟩ ohneHaushalt .wohnungsinhaber = none := by decide
example : anzeigepflichtig ⟨2026, 3, 1⟩ .anstalt ohneHaushalt .anstaltsleitung = some .ja ∧
    anzeigepflichtig ⟨2026, 3, 1⟩ .anstalt ohneHaushalt (.stufe .wohnungsinhaber) = some .nein ∧
    anzeigepflichtig ⟨2026, 3, 1⟩ .sonst ohneHaushalt .erstfinder = some .ja ∧
    anzeigepflichtig ⟨2026, 3, 1⟩ .wohnsitz ohneHaushalt .erstfinder = some .nein ∧
    anzeigepflichtig ⟨2026, 3, 1⟩ .wohnsitz (fun _ => false) .erstfinder = some .offen ∧
    anzeigepflichtig ⟨2026, 3, 1⟩ .wohnsitz ohneHaushalt (.stufe .wohnungsinhaber) = some .ja := by decide
example : beigezogenePflichtig ⟨2026, 3, 1⟩ false true false = some false ∧
    beigezogenePflichtig ⟨2026, 3, 1⟩ true false false = some false := by decide
example : zugang ⟨2026, 3, 1⟩ false .gemeinde = some .angezeigt ∧ zugang ⟨2026, 3, 1⟩ false .totenbeschau = some .angezeigt ∧
    zugang ⟨2026, 3, 1⟩ false .bundespolizei = some .nichtGenannt ∧ zugang ⟨2026, 3, 1⟩ true .bundespolizei = some .angezeigt ∧
    zugang ⟨2026, 3, 1⟩ false .bestattungsunternehmen = some .weiterzuleiten := by decide
example : behandlungsscheinGenuegt ⟨2026, 3, 1⟩ true true true .ja = some .ja ∧
    behandlungsscheinGenuegt ⟨2026, 3, 1⟩ false true true .ja = some .nein ∧
    behandlungsscheinGenuegt ⟨2026, 3, 1⟩ true false true .ja = some .nein ∧
    behandlungsscheinGenuegt ⟨2026, 3, 1⟩ true true false .ja = some .nein ∧
    behandlungsscheinGenuegt ⟨2026, 3, 1⟩ true true true .offen = some .offen := by decide
example : beschauBekleidetZulaessig ⟨2026, 3, 1⟩ .ja .ja = some .ja ∧
    beschauBekleidetZulaessig ⟨2026, 3, 1⟩ .ja .nein = some .nein ∧
    beschauBekleidetZulaessig ⟨2026, 3, 1⟩ .nein .ja = some .nein := by decide
example : protokollRegelgerecht ⟨2026, 3, 1⟩ true false false = some true ∧ protokollRegelgerecht ⟨2026, 3, 1⟩ true true true = some true ∧
    protokollRegelgerecht ⟨2026, 3, 1⟩ true true false = some false ∧ protokollRegelgerecht ⟨2026, 3, 1⟩ false false true = some false := by
  decide
example : drucksortenKosten ⟨2026, 3, 1⟩ true = some .sterbeort ∧ drucksortenKosten ⟨2026, 3, 1⟩ false = some .auffindungsort := by
  decide
example : papierFormgerecht ⟨2026, 3, 1⟩ true true true = some .ja ∧ papierFormgerecht ⟨2026, 3, 1⟩ false false true = some .ja ∧
    papierFormgerecht ⟨2026, 3, 1⟩ true false true = some .offen ∧ papierFormgerecht ⟨2026, 3, 1⟩ true true false = some .nein := by
  decide
example : anordnungPflicht ⟨2026, 3, 1⟩ .ja .ja = some .ja ∧ anordnungPflicht ⟨2026, 3, 1⟩ .ja .nein = some .nein ∧
    anordnungPflicht ⟨2013, 12, 31⟩ .ja .ja = some .ja ∧
    anordnungPflicht ⟨2010, 9, 16⟩ .ja .ja = none := by decide
example : gemeindeLast ⟨2026, 3, 1⟩ true true = some ⟨true, true, false⟩ ∧
    gemeindeLast ⟨2026, 3, 1⟩ true false = some ⟨false, true, true⟩ ∧
    gemeindeLast ⟨2026, 3, 1⟩ false true = none := by decide
example : unterbrechen ⟨2026, 3, 1⟩ true .ja = some .ja ∧ unterbrechen ⟨2026, 3, 1⟩ true .nein = some .nein ∧
    unterbrechen ⟨2026, 3, 1⟩ false .ja = some .nein ∧ unterbrechen ⟨2009, 1, 1⟩ true .ja = none := by decide
example : obduktionsrechtGilt ⟨2026, 3, 1⟩ .vollstaendig = some .ja ∧
    obduktionsrechtGilt ⟨2026, 3, 1⟩ .koerperhoehlenEroeffnet = some .ja ∧
    obduktionsrechtGilt ⟨2026, 3, 1⟩ .operativerEingriff = some .ja ∧
    obduktionsrechtGilt ⟨2026, 3, 1⟩ .aeussereBesichtigung = some .offen := by decide

end AustrianLawLean.StmkLBG.Anzeige
