import AustrianLawLean.GemeindeOrdnung.Sitzungsfristen
import AustrianLawLean.Grundlagen.Wertung

/-!
# NÖ Gemeindeordnung 1973: Aufsicht über die Gemeinden

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, NÖ Gemeindeordnung 1973, Gesetzesnummer 20000105, Fassung vom 27. Dezember 2026, CC BY 4.0.
Die Bestimmungen (Dokumentnummern `LNO…`):

* **§ 86 Abs 1** (`LNO40085268`): „Aufsichtsbehörde erster Instanz ist, soferne die Gesetze nicht anderes bestimmen, die
  Bezirkshauptmannschaft, soweit es sich jedoch um Angelegenheiten der Vollziehung des III. Hauptstückes, um die Überprüfung der
  Gemeindegebarung (§ 89), um die Verordnungsüberprüfung (§ 88), um die Genehmigungspflicht (§ 90) und um die Auflösung des
  Gemeinderates (§ 94) handelt, die Landesregierung.“
* **§ 88** (`LNO40085270`): Die Landesregierung hat gesetzwidrige Verordnungen „nach Anhörung der Gemeinde durch Verordnung
  aufzuheben“; die Anhörung gilt auch als erfolgt, wenn die aufgeforderte Äußerung nicht in der gesetzten Frist einlangt. Abs 2:
  Die Verordnung der Landesregierung tritt, „sofern nichts anderes bestimmt ist, mit dem der Kundmachung ihrer Verordnung im
  Landesgesetzblatt folgenden Tag in Kraft“. Abs 3: „Nach Ablauf von sechs Monaten nach dem Einlangen der von der Gemeinde
  erlassenen Verordnung bei der Aufsichtsbehörde ist ihre Aufhebung nicht mehr zulässig.“
* **§ 89 Abs 2** (`LNO40085271`): „Der Bürgermeister hat die aufgrund des Überprüfungsergebnisses getroffenen Maßnahmen innerhalb
  von drei Monaten der Aufsichtsbehörde mitzuteilen.“
* **§ 90 Abs 5** (`LNO40085272`): „Die Genehmigung ist zu versagen, wenn:“ die Maßnahme „einer Bestimmung dieses Gesetzes widerspricht“
  und die Rechtswidrigkeit nicht fristgerecht behoben wird (Z 1), „die Maßnahme nicht im Voranschlag vorgesehen ist und die Folgebelastungen nicht in der
  mittelfristigen Finanzplanung berücksichtigt wurden“ (Z 2), sie nach Abs 1 Z 1 die Gefahr einer dauernden Schmälerung des
  Gemeindevermögens (Z 3) oder nach Z 2 und 3 eine übermäßige Verschuldung mit sich bringt (Z 4).
* **§ 91 Abs 2** (`LNO40001767`): „Nach fruchtlosem Ablauf der Frist (Abs. 1) oder bei Gefahr im Verzuge kann die
  Aufsichtsbehörde in Fällen unbedingter Notwendigkeit die erforderlichen Maßnahmen an Stelle und auf Kosten der Gemeinde selbst
  treffen.“
* **§ 92** (`LNO40001768`): Beschlüsse, die Gesetze oder Verordnungen verletzen, „hat die Aufsichtsbehörde aufzuheben. Wenn der
  Beschluß bereits vollzogen ist und ein Dritter gutgläubig Rechte erworben hat, ist eine Aufhebung durch die Aufsichtsbehörde
  nicht mehr zulässig.“ Abs 3: Ist eine alsbaldige Entscheidung nicht möglich „oder ist Gefahr im Verzuge“, kann das Innehalten
  „bis zu drei Monaten“ angeordnet werden.
* **§ 93** (`LNO40001769`): Rechtskräftige, gesetzwidrige Bescheide nur aus vier Gründen; der erste nicht mehr „Nach Ablauf von
  drei Jahren nach Erlassung eines solchen Bescheides“, ab Zustellung der Ausfertigung.
* **§ 94** (`LNO40001770`): Auflösung möglich bei wiederholter offensichtlicher Gesetzesverletzung entgegen begründeten
  Vorhalten oder bei Nichterfüllung der Aufgaben „innerhalb von sechs Monaten“ nach Vorhalt; Pflicht, „wenn während der
  Funktionsperiode weniger als zwei Drittel der Gemeinderatsmandate besetzt sind“, aber nicht „bevor die Wahlen“ der
  Gemeindeorgane vorgenommen worden sind.
* **§ 85 Abs 3** (`LNO40001761`): „Das Aufsichtsrecht ist unter möglichster Bedachtnahme auf die Eigenverantwortlichkeit der
  Gemeinde und unter möglichster Schonung erworbener Rechte Dritter auszuüben.“

## Annahme zum Anwendungsbereich

Alle Funktionen setzen eine Angelegenheit des eigenen Wirkungsbereichs aus dem Bereich der Landesvollziehung voraus
(§ 85 Abs 2 NÖ GemO, `LNO40001761`). „Alle Bestimmungen dieses Hauptstückes sind nur auf Angelegenheiten des eigenen Wirkungsbereiches der Gemeinde aus dem
Bereich der Landesvollziehung anzuwenden.“

## Geltungsbeginn

§§ 86 und 88 bis 90 ab dem 27. Jänner 2026, §§ 91 bis 94 im RIS ab dem 1. Jänner 2015 (Erfassungsstichtag für ältere
Änderungen). Die Funktionen nehmen den Tag der Maßnahme und geben für einen früheren Tag `none`. Ältere Fassungen sind nicht
gelesen.

## Rechtsprechung

Abgefragt am 27. Dezember 2026 in den Rechtssätzen (VwGH, VfGH) zu `GdO NÖ 1973` §§ 88, 90 und 92 bis 94.

* **VwGH 14. Dezember 2007, 2006/05/0152** (`ECLI:AT:VWGH:2007:2006050152.X14`): »Auch auf die Ausübung des Aufsichtsrechtes nach
  § 93 Abs. 1 NÖ Gemeindeordnung 1973 (Hinweis auf die zur OÖ Gemeindeordnung ergangenen hg. Beschlüsse vom 22. Jänner 1991, Zl.
  90/05/0240, und vom 18. Juni 1991, Zl. 91/05/0058) besteht daher kein Rechtsanspruch.« Zur damaligen Gliederung.
* **VwGH 28. September 1993, 92/12/0252** (`ECLI:AT:VWGH:1993:1992120252.X02`): Beschlüsse, die einem Bescheid oder einer
  Verordnung zugrunde liegen, sind nicht nach § 92 zu prüfen, sondern nach den §§ 88 und 93; »Hierunter fällt ein Beschluß
  nicht, mit dem die Erlassung einer Verordnung abgelehnt wird.« Deshalb die Eingabe `bescheidOderVerordnung` in
  `beschlussAufzuheben`.
* §§ 88, 90, 92 und 94: die übrigen Treffer betreffen Raumordnung und frühere Fassungen; sie ändern an den Antworten nichts.

* **Analogie:** Zur gleichlautenden Klausel des Burgenlands hat der VwGH die Verhältnismäßigkeit verlangt (2011/06/0213, 10. April
  2012). Zur niederösterreichischen Klausel ist dazu kein Rechtssatz verarbeitet; das Modell liest sie gleich.

## Lesarten

* **Organwahlen (§ 94 Abs 2 Satz 2):** Der Satz steht im Absatz über die Pflicht, spricht aber von „Eine Auflösung“. Ohne
  Wahlen gibt das Modell ohne Gründe nach Abs 1 `nicht`, mit Gründen `offen`, gleich wie viele Mandate besetzt sind.
* **Zwei Drittel (§ 121):** 23 Mandate ergeben 15. Dass die Rundung in allen Hauptstücken gilt, sagt § 121 ausdrücklich erst seit
  dem 27. Jänner 2026 (`LNO40085303`); die Fassung davor (`LNO40001797`) rundet gleich, ohne diesen Satz. Das Modell rundet auch
  für Tage davor so.
* **Frist des § 89 Abs 2:** Der Text nennt keinen Beginn; gerechnet ab Übermittlung nur `ja` oder `offen`.
* **§ 90 Abs 5 Z 3 Satz 2** (keine Schmälerung bei Einnahmesteigerungen und anderen Vorteilen) ist Teil der Wertung
  `gefahrDauernderSchmaelerung`.

* **Verhältnismäßigkeit** ist eine Wertung der Aufsichtsbehörde (`verhaeltnismaessig`) bei der Aufhebung von Bescheiden und
  bei der Auflösung als Ermessensentscheidung, nicht dort, wo das Gesetz die Aufhebung oder Auflösung vorschreibt. In Niederösterreich ist die
  Aufhebung von Beschlüssen Pflicht und kennt diese Wertung nicht.

* **Sechs Monate (§ 88 Abs 3), drei Jahre (§ 93 Abs 2), drei Monate (§ 92 Abs 3):** Endet die Frist an einem freien Tag, ist
  der Zeitraum bis zum nächsten Werktag `offen`.
* **§ 90 Abs 5 Z 2:** „und“ verlangt beide Mängel zugleich.
* **§ 90 Abs 5 Z 4:** Die Bedeckung aus der operativen Gebarung schließt die Gefahr „insbesondere nicht“ aus; das Modell führt
  die übermäßige Verschuldung als Wertung des Aufrufers, nachdem er das geprüft hat.

## Befunde

* **Beschlüsse müssen aufgehoben werden (`beschluss_muss`).** Anders als bei § 90 Abs 2 Bgld. GemO und in Oberösterreich ist es eine
  Pflicht (das Burgenland kennt sie nur bei den Verfahrensverstößen des § 43), außer ein gutgläubiger Dritter hat aus dem vollzogenen Beschluss Rechte erworben.
* **Innehalten schon bei einem (`innehalten_eines_genuegt`).**
* **Nach sechs Monaten hebt die Aufsichtsbehörde die Verordnung nicht mehr auf (`nach_sechs_monaten_sicher`).** Das Recht
  des Verfassungsgerichtshofs bleibt davon unberührt.

## Nicht modelliert

* § 85 (Grundsätze), § 86 Abs 2 und 3, § 87 (Auskunfts- und Anzeigepflicht; die Anzeigen nach Abs 2 samt Untersagung), § 89
  Abs 1 und die Veröffentlichung, § 90 Abs 6 (Abwägung), § 92 Abs 2, § 94 Abs 3 bis 7 (Beirat, Regierungskommissär), § 95
  (Parteistellung). § 90 Abs 1, 2, 4 und 7 steht in `NOeGO/Haushalt.lean`.
-/

-- Modultabelle: §§ 86, 88 bis 94 NÖ GemO (Niederösterreich, Aufsicht) | `beschluss_muss`, `innehalten_eines_genuegt`, `nach_sechs_monaten_sicher`

namespace AustrianLawLean.NOeGO.Aufsicht

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.GemeindeOrdnung.Sitzungsfristen

/-! ## § 86: Aufsichtsbehörde -/

/-- Worum es geht. -/
inductive Gegenstand where
  | hauptstueckIII
  | gebarungspruefung
  | verordnungsueberpruefung
  | genehmigungspflicht
  | aufloesung
  /-- Anzeigen und Untersagungen nach § 87 Abs 2. -/
  | anzeigeUntersagung
  | sonstiges
  deriving DecidableEq, Repr

/-- Die Antwort auf die Frage nach der Behörde. -/
inductive Behoerde where
  | bezirkshauptmannschaft
  | landesregierung
  | anderesGesetz
  deriving DecidableEq, Repr

/-- § 86 Abs 1, § 87 Abs 2: Aufsichtsbehörde erster Instanz. -/
def aufsichtsbehoerde (g : Gegenstand) (sondergesetz : Bool) (stichtag : Datum) : Option Behoerde :=
  seit ⟨2026, 1, 27⟩ stichtag
    (if sondergesetz then .anderesGesetz
     else match g with
       | .sonstiges => .bezirkshauptmannschaft
       | _ => .landesregierung)

example : aufsichtsbehoerde .verordnungsueberpruefung false ⟨2026, 2, 2⟩ = some .landesregierung ∧
    aufsichtsbehoerde .aufloesung false ⟨2026, 2, 2⟩ = some .landesregierung ∧
    aufsichtsbehoerde .sonstiges false ⟨2026, 2, 2⟩ = some .bezirkshauptmannschaft ∧
    aufsichtsbehoerde .aufloesung true ⟨2026, 2, 2⟩ = some .anderesGesetz ∧
    aufsichtsbehoerde .aufloesung false ⟨2026, 1, 26⟩ = none := by decide +kernel

/-! ## § 88: Verordnungsprüfung -/

/-- § 88 Abs 1 und 3: Kann die Verordnung am Tag `tag` aufgehoben werden? `eingelangt`: Einlangen bei der Aufsichtsbehörde,
`angehoert`: die Gemeinde hat sich geäußert oder die gesetzte Frist ist ohne Äußerung abgelaufen. -/
def verordnungAufhebbar (gesetzwidrig : Wertung) (angehoert : Bool) (eingelangt tag : Datum) : Option Wertung :=
  seit ⟨2026, 1, 27⟩ tag
    (gesetzwidrig.und ((Wertung.ofBool angehoert).und (binnenMonaten eingelangt tag 6)))

/-- Ohne Anhörung wird nie aufgehoben. -/
theorem ohne_anhoerung_nie (w : Wertung) (e t : Datum) : verordnungAufhebbar w false e t ≠ some .ja := by
  unfold verordnungAufhebbar seit
  split
  · cases w <;> simp [Wertung.ofBool, Wertung.und]
  · simp

/-- Nach Ablauf der sechs Monate (und des nächsten Werktags) kann die Landesregierung die Verordnung nicht mehr aufheben. -/
theorem nach_sechs_monaten_sicher (w : Wertung) (a : Bool) (e t : Datum) (h : binnenMonaten e t 6 = .nein) :
    verordnungAufhebbar w a e t ≠ some .ja := by
  unfold verordnungAufhebbar seit
  rw [h]
  split
  · cases w <;> cases a <;> simp [Wertung.ofBool, Wertung.und]
  · simp

/-- Beispiel: Einlangen am Montag, 1. März 2027: am 1. September 2027 noch aufhebbar, am 2. September nicht mehr. -/
example : verordnungAufhebbar .ja true ⟨2027, 3, 1⟩ ⟨2027, 9, 1⟩ = some .ja ∧
    verordnungAufhebbar .ja true ⟨2027, 3, 1⟩ ⟨2027, 9, 2⟩ = some .nein ∧
    verordnungAufhebbar .ja false ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ = some .nein ∧
    verordnungAufhebbar .nein true ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ = some .nein ∧
    verordnungAufhebbar .offen true ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ = some .offen ∧
    verordnungAufhebbar .ja true ⟨2025, 9, 1⟩ ⟨2026, 1, 26⟩ = none := by decide +kernel

/-- § 88 Abs 2: Wann tritt die Aufhebungsverordnung in Kraft? Bestimmt sie selbst etwas anderes, sagt das Modell nichts. -/
def aufhebungInKraftAb (kundmachung : Datum) (andereAnordnung : Bool) : Option Datum :=
  if andereAnordnung then none else seit ⟨2026, 1, 27⟩ kundmachung (kundmachung.plusTage 1)

example : aufhebungInKraftAb ⟨2027, 3, 1⟩ false = some ⟨2027, 3, 2⟩ ∧ aufhebungInKraftAb ⟨2027, 3, 1⟩ true = none ∧
    aufhebungInKraftAb ⟨2026, 1, 26⟩ false = none := by decide +kernel

/-- § 89 Abs 2: Mitteilung der Maßnahmen nach der Gebarungsprüfung binnen drei Monaten ab Übermittlung des Ergebnisses
(Lesart: frühester Beginn; der Text nennt keinen, ein späterer Beginn ist möglich, daher nie `nein`). -/
def massnahmenMitteilungRechtzeitig (uebermittlung mitteilung stichtag : Datum) : Option Wertung :=
  seit ⟨2026, 1, 27⟩ stichtag (if binnenMonaten uebermittlung mitteilung 3 = .ja then .ja else .offen)

example : massnahmenMitteilungRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 4, 4⟩ ⟨2027, 4, 4⟩ = some .ja ∧
    massnahmenMitteilungRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 4, 7⟩ ⟨2027, 4, 7⟩ = some .offen := by decide +kernel

/-! ## § 90 Abs 5: Die Genehmigung ist zu versagen -/

/-- Welche Maßnahme genehmigt werden soll (§ 90 Abs 1). -/
inductive Massnahme where
  | liegenschaft
  | darlehenHaftungZahlungspflicht
  deriving DecidableEq, Repr

/-- Die Umstände des § 90 Abs 5. -/
structure Genehmigungslage where
  art : Massnahme
  /-- Widerspruch zu einer Bestimmung der NÖ Gemeindeordnung, nicht fristgerecht behoben (Z 1) -/
  widerspruchUnbehoben : Wertung := .offen
  nichtImVoranschlag : Bool
  folgenNichtImFinanzplan : Bool
  gefahrDauernderSchmaelerung : Wertung := .offen
  uebermaessigeVerschuldung : Wertung := .offen

/-- § 90 Abs 5: Muss die Genehmigung versagt werden? `ja` heißt Pflicht („ist zu versagen“). -/
def versagungPflicht (l : Genehmigungslage) (stichtag : Datum) : Option Wertung :=
  seit ⟨2026, 1, 27⟩ stichtag
    (l.widerspruchUnbehoben.oder
      ((Wertung.ofBool (l.nichtImVoranschlag && l.folgenNichtImFinanzplan)).oder
        (match l.art with
         | .liegenschaft => l.gefahrDauernderSchmaelerung
         | .darlehenHaftungZahlungspflicht => l.uebermaessigeVerschuldung)))

/-- Nur ein fehlender Voranschlagsansatz zwingt nicht zur Versagung, solange die Folgebelastungen im Finanzplan stehen. -/
theorem voranschlag_allein_zwingt_nicht (s : Datum) (h : Datum.le ⟨2026, 1, 27⟩ s = true) :
    versagungPflicht ⟨.liegenschaft, .nein, true, false, .nein, .nein⟩ s = some .nein := by
  simp [versagungPflicht, seit, h, Wertung.oder, Wertung.ofBool]

/-- Die Verschuldung zählt nur bei Darlehen, Haftungen und Zahlungspflichten, nicht bei Liegenschaften. -/
theorem verschuldung_nur_bei_schulden (s : Datum) (h : Datum.le ⟨2026, 1, 27⟩ s = true) :
    versagungPflicht ⟨.liegenschaft, .nein, false, false, .nein, .ja⟩ s = some .nein ∧
    versagungPflicht ⟨.darlehenHaftungZahlungspflicht, .nein, false, false, .ja, .nein⟩ s = some .nein := by
  simp [versagungPflicht, seit, h, Wertung.oder, Wertung.ofBool]

example : versagungPflicht ⟨.liegenschaft, .nein, true, true, .nein, .nein⟩ ⟨2026, 2, 2⟩ = some .ja ∧
    versagungPflicht ⟨.liegenschaft, .nein, false, false, .ja, .nein⟩ ⟨2026, 2, 2⟩ = some .ja ∧
    versagungPflicht ⟨.darlehenHaftungZahlungspflicht, .nein, false, false, .nein, .ja⟩ ⟨2026, 2, 2⟩ = some .ja ∧
    versagungPflicht ⟨.darlehenHaftungZahlungspflicht, .offen, false, false, .nein, .nein⟩ ⟨2026, 2, 2⟩ = some .offen ∧
    versagungPflicht ⟨.liegenschaft, .ja, false, false, .nein, .nein⟩ ⟨2026, 1, 26⟩ = none := by decide +kernel

/-! ## § 91: Abhilfe bei Nichterfüllung von Leistungspflichten -/

/-- § 91 Abs 2: Kann die Aufsichtsbehörde die Maßnahmen selbst treffen? Nur bei einer durch Gesetz auferlegten Verpflichtung
zur Erbringung einer Leistung, die die Gemeinde nicht erfüllt (§ 91 Abs 1; `pflichtNichtErfuellt`). Nach fruchtlosem Fristablauf oder bei Gefahr im Verzug,
jeweils nur „in Fällen unbedingter Notwendigkeit“. `bescheidAnstelle`: Die Maßnahme wäre ein Bescheid an Stelle säumiger
Organe; dazu ist die Behörde „nicht berufen“ (Abs 3). -/
def abhilfeZulaessig (pflichtNichtErfuellt fristFruchtlos gefahrImVerzug unbedingtNotwendig : Wertung) (bescheidAnstelle : Bool)
    (stichtag : Datum) :
    Option Wertung :=
  seit ⟨2015, 1, 1⟩ stichtag
    (if bescheidAnstelle then .nein else pflichtNichtErfuellt.und ((fristFruchtlos.oder gefahrImVerzug).und unbedingtNotwendig))

/-- Auch bei Gefahr im Verzug braucht es die unbedingte Notwendigkeit. -/
theorem notwendigkeit_noetig (a b c : Wertung) (d : Bool) (s : Datum) : abhilfeZulaessig a b c .nein d s ≠ some .ja := by
  unfold abhilfeZulaessig seit
  split
  · cases a <;> cases b <;> cases c <;> cases d <;> simp [Wertung.und, Wertung.oder]
  · simp

example : abhilfeZulaessig .ja .ja .nein .ja false ⟨2026, 1, 1⟩ = some .ja ∧
    abhilfeZulaessig .ja .nein .ja .ja false ⟨2026, 1, 1⟩ = some .ja ∧
    abhilfeZulaessig .ja .nein .nein .ja false ⟨2026, 1, 1⟩ = some .nein ∧
    abhilfeZulaessig .ja .ja .ja .nein false ⟨2026, 1, 1⟩ = some .nein ∧
    abhilfeZulaessig .ja .ja .ja .ja false ⟨2014, 12, 31⟩ = none ∧
    abhilfeZulaessig .ja .ja .ja .ja true ⟨2026, 1, 1⟩ = some .nein := by decide +kernel

/-! ## § 92: Beschlüsse -/

/-- § 92 Abs 1: Muss die Aufsichtsbehörde den Beschluss eines Kollegialorgans aufheben? Sie „hat aufzuheben“, nicht mehr, wenn er
vollzogen ist und ein Dritter gutgläubig Rechte erworben hat. Hat der Beschluss einen Bescheid oder eine Verordnung zum
Gegenstand, gilt § 92 nicht (VwGH 92/12/0252): dann §§ 88 oder 93, hier `offen`.
Ein Beschluss, der eine Verordnung ablehnt, zählt nicht dazu. -/
def beschlussAufzuheben (bescheidOderVerordnung : Bool) (verletztGesetzOderVerordnung : Wertung) (vollzogen dritterGutglaeubigErworben : Bool) (stichtag : Datum) :
    Option Wertung :=
  seit ⟨2015, 1, 1⟩ stichtag
    (if bescheidOderVerordnung then .offen
     else if vollzogen && dritterGutglaeubigErworben then .nein else verletztGesetzOderVerordnung)

/-- Ein gesetzwidriger Beschluss ist aufzuheben, außer er ist vollzogen und ein gutgläubiger Dritter hat erworben. -/
theorem beschluss_muss (v d : Bool) (h : (v && d) = false) (s : Datum) (hs : Datum.le ⟨2015, 1, 1⟩ s = true) :
    beschlussAufzuheben false .ja v d s = some .ja := by
  simp [beschlussAufzuheben, seit, hs, h]

example : beschlussAufzuheben false .ja true true ⟨2026, 1, 1⟩ = some .nein ∧
    beschlussAufzuheben false .ja true false ⟨2026, 1, 1⟩ = some .ja ∧
    beschlussAufzuheben false .ja false true ⟨2026, 1, 1⟩ = some .ja ∧
    beschlussAufzuheben false .offen false false ⟨2026, 1, 1⟩ = some .offen ∧
    beschlussAufzuheben false .ja false false ⟨2014, 12, 31⟩ = none ∧
    beschlussAufzuheben true .ja false false ⟨2026, 1, 1⟩ = some .offen := by decide +kernel

/-- § 92 Abs 3: Darf das Innehalten angeordnet werden? Wenn keine baldige Entscheidung möglich ist **oder** Gefahr im Verzug
ist; `von`, `bis`: Zeitraum der Anordnung, höchstens drei Monate. -/
def innehaltenZulaessig (baldigeEntscheidungUnmoeglich gefahrImVerzug : Wertung) (von bis : Datum) (stichtag : Datum) :
    Option Wertung :=
  seit ⟨2015, 1, 1⟩ stichtag
    ((baldigeEntscheidungUnmoeglich.oder gefahrImVerzug).und (binnenMonaten von bis 3))

/-- Schon eine Voraussetzung genügt (anders als im Burgenland, § 90 Abs 3 Bgld. GemO). -/
theorem innehalten_eines_genuegt (v b s : Datum) (hd : binnenMonaten v b 3 = .ja) (hs : Datum.le ⟨2015, 1, 1⟩ s = true) :
    innehaltenZulaessig .nein .ja v b s = some .ja := by
  simp [innehaltenZulaessig, seit, hs, hd, Wertung.oder, Wertung.und]

example : innehaltenZulaessig .ja .nein ⟨2027, 1, 4⟩ ⟨2027, 4, 4⟩ ⟨2027, 1, 4⟩ = some .ja ∧
    innehaltenZulaessig .ja .nein ⟨2027, 1, 4⟩ ⟨2027, 4, 7⟩ ⟨2027, 1, 4⟩ = some .nein ∧
    innehaltenZulaessig .nein .nein ⟨2027, 1, 4⟩ ⟨2027, 2, 4⟩ ⟨2027, 1, 4⟩ = some .nein := by decide +kernel

/-! ## § 93: Rechtskräftige Bescheide -/

/-- Die Gesetzwidrigkeit und die vier Gründe des § 93 Abs 1. -/
structure Bescheidmaengel where
  /-- § 93 Abs 1: Nur „gesetzwidrige“ Bescheide. -/
  gesetzwidrig : Wertung := .offen
  unzustaendigOderFalschBesetzt : Wertung := .offen
  strafgesetzwidrigerErfolg : Wertung := .offen
  undurchfuehrbar : Wertung := .offen
  mitNichtigkeitBedroht : Wertung := .offen
  /-- Zu lit d: Eine Befristung im verwiesenen Gesetz ist gewahrt (Analogie zu VwGH Ra 2015/06/0107, Burgenland). -/
  nichtigkeitsfristGewahrt : Wertung := .offen

/-- § 93: Kann der rechtskräftige Bescheid am Tag `tag` aufgehoben werden? `zugestellt`: Zustellung der Ausfertigung oder
mündliche Verkündung (Abs 2). `verhaeltnismaessig`: Schonung erworbener Rechte Dritter ist gewahrt (§ 85 Abs 3). -/
def bescheidAufhebbar (rechtskraeftig : Bool) (m : Bescheidmaengel) (verhaeltnismaessig : Wertung) (zugestellt tag : Datum) : Option Wertung :=
  seit ⟨2015, 1, 1⟩ tag
    ((((Wertung.ofBool rechtskraeftig).und m.gesetzwidrig).und verhaeltnismaessig).und
      ((m.unzustaendigOderFalschBesetzt.und (binnenMonaten zugestellt tag 36)).oder
        (m.strafgesetzwidrigerErfolg.oder (m.undurchfuehrbar.oder (m.mitNichtigkeitBedroht.und m.nichtigkeitsfristGewahrt)))))

/-- Bloße Rechtswidrigkeit ohne einen der vier Gründe trägt keine Aufhebung. -/
theorem ohne_grund_bleibt_bescheid (z s : Datum) (h : Datum.le ⟨2015, 1, 1⟩ s = true) :
    bescheidAufhebbar true ⟨.ja, .nein, .nein, .nein, .nein, .ja⟩ .ja z s = some .nein := by
  simp [bescheidAufhebbar, seit, h, Wertung.ofBool, Wertung.und, Wertung.oder]

example : bescheidAufhebbar true ⟨.ja, .ja, .nein, .nein, .nein, .ja⟩ .ja ⟨2027, 1, 4⟩ ⟨2030, 1, 4⟩ = some .ja ∧
    bescheidAufhebbar true ⟨.ja, .ja, .nein, .nein, .nein, .ja⟩ .ja ⟨2027, 1, 4⟩ ⟨2030, 1, 8⟩ = some .nein ∧
    bescheidAufhebbar true ⟨.ja, .nein, .nein, .ja, .nein, .ja⟩ .ja ⟨2027, 1, 4⟩ ⟨2035, 1, 4⟩ = some .ja ∧
    bescheidAufhebbar false ⟨.ja, .ja, .ja, .ja, .ja, .ja⟩ .ja ⟨2027, 1, 4⟩ ⟨2027, 2, 1⟩ = some .nein ∧
    bescheidAufhebbar true ⟨.ja, .ja, .nein, .nein, .nein, .ja⟩ .ja ⟨2012, 1, 4⟩ ⟨2014, 12, 31⟩ = none := by decide +kernel

/-! ## § 94: Auflösung des Gemeinderats -/

/-- Die Lage zur Auflösung. `besetzt` von `mandate` Mandaten; `organwahlenErfolgt`: Bürgermeister, Gemeindevorstand, Vizebürgermeister
und Prüfungsausschuss sind gewählt. -/
structure Aufloesungslage where
  wiederholtOffensichtlichGegenVorhalt : Wertung := .offen
  aufgabenNachVorhaltNichtErfuellt : Wertung := .offen
  /-- Schonung erworbener Rechte und Eigenverantwortlichkeit (§ 85 Abs 3); zählt nur, wo die Auflösung Ermessen ist. -/
  verhaeltnismaessig : Wertung := .offen
  mandate : Nat
  besetzt : Nat
  organwahlenErfolgt : Bool

/-- Wie die Aufsicht verfahren darf oder muss. -/
inductive Aufloesung where
  | muss
  | darf
  | nicht
  | offen
  deriving DecidableEq, Repr

/-- Zwei Drittel der Mandate, gerundet nach § 121 NÖ GemO: nur über 0,5 aufgerundet (23 Mandate: 15). -/
def zweiDrittelGerundet (mandate : Nat) : Nat := (2 * mandate + 1) / 3

example : zweiDrittelGerundet 21 = 14 ∧ zweiDrittelGerundet 22 = 15 ∧ zweiDrittelGerundet 23 = 15 := by decide

/-- § 94 Abs 1 und 2: Weniger als zwei Drittel (gerundet, § 121) besetzt und die Organwahlen erfolgt: muss. Sonst darf aus Abs 1.
Ohne Organwahlen: aus Abs 2 nicht; ob der Satz auch Abs 1 sperrt, ist `offen`, gleich wie viele Mandate besetzt sind. -/
def aufloesung (l : Aufloesungslage) (stichtag : Datum) : Option Aufloesung :=
  seit ⟨2015, 1, 1⟩ stichtag
    (if l.mandate < l.besetzt then .offen
     else if !l.organwahlenErfolgt then
       (match (l.wiederholtOffensichtlichGegenVorhalt.oder l.aufgabenNachVorhaltNichtErfuellt).und l.verhaeltnismaessig with
        | .nein => .nicht
        | _ => .offen)
     else if l.besetzt < zweiDrittelGerundet l.mandate then .muss
     else match (l.wiederholtOffensichtlichGegenVorhalt.oder l.aufgabenNachVorhaltNichtErfuellt).und l.verhaeltnismaessig with
       | .ja => .darf
       | .nein => .nicht
       | .offen => .offen)

/-- Ohne Organwahlen und ohne Gründe nach Abs 1 wird eine unterbesetzte Vertretung nicht aufgelöst (§ 94 Abs 2 Satz 2). -/
theorem vor_organwahlen_unterbesetzt_nicht (l : Aufloesungslage) (h : l.organwahlenErfolgt = false) (hm : l.besetzt ≤ l.mandate)
    (hv : l.wiederholtOffensichtlichGegenVorhalt = .nein) (ha : l.aufgabenNachVorhaltNichtErfuellt = .nein)
    (s : Datum) (hs : Datum.le ⟨2015, 1, 1⟩ s = true) :
    aufloesung l s = some .nicht := by
  have h1 : ¬ l.mandate < l.besetzt := by omega
  have h2 : ∀ x : Wertung, Wertung.und .nein x = .nein := fun x => by cases x <;> rfl
  have h3 : Wertung.oder .nein .nein = .nein := rfl
  simp [aufloesung, seit, hs, h1, h, hv, ha, h2, h3]

example : aufloesung ⟨.nein, .nein, .ja, 21, 13, true⟩ ⟨2026, 1, 1⟩ = some .muss ∧
    aufloesung ⟨.nein, .nein, .ja, 21, 14, true⟩ ⟨2026, 1, 1⟩ = some .nicht ∧
    aufloesung ⟨.ja, .ja, .ja, 21, 13, false⟩ ⟨2026, 1, 1⟩ = some .offen ∧
    aufloesung ⟨.nein, .nein, .ja, 21, 13, false⟩ ⟨2026, 1, 1⟩ = some .nicht ∧
    aufloesung ⟨.ja, .nein, .ja, 21, 21, true⟩ ⟨2026, 1, 1⟩ = some .darf ∧
    aufloesung ⟨.nein, .offen, .ja, 21, 21, true⟩ ⟨2026, 1, 1⟩ = some .offen ∧
    aufloesung ⟨.nein, .nein, .ja, 21, 22, true⟩ ⟨2026, 1, 1⟩ = some .offen ∧
    aufloesung ⟨.ja, .nein, .ja, 21, 21, true⟩ ⟨2014, 12, 31⟩ = none ∧
    aufloesung ⟨.nein, .nein, .ja, 23, 15, true⟩ ⟨2026, 1, 1⟩ = some .nicht ∧
    aufloesung ⟨.nein, .nein, .ja, 23, 14, true⟩ ⟨2026, 1, 1⟩ = some .muss ∧
    aufloesung ⟨.ja, .nein, .ja, 21, 21, false⟩ ⟨2026, 1, 1⟩ = some .offen := by decide +kernel

/-! ## § 85 Abs 3: Schonung erworbener Rechte -/

/-- Verletzt die Aufhebung die Schonung erworbener Rechte, unterbleibt sie, gleich welcher Mangel vorliegt. -/
theorem unverhaeltnismaessig_nie_noe (r : Bool) (m : Bescheidmaengel) (z t : Datum) :
    bescheidAufhebbar r m .nein z t ≠ some .ja := by
  unfold bescheidAufhebbar seit
  split
  · have h : ∀ x : Wertung, x.und .nein = .nein := fun x => by cases x <;> rfl
    have h' : ∀ x : Wertung, Wertung.und .nein x = .nein := fun x => by cases x <;> rfl
    simp [h, h']
  · simp

example : bescheidAufhebbar true ⟨.ja, .ja, .ja, .ja, .ja, .ja⟩ .nein ⟨2027, 1, 4⟩ ⟨2027, 2, 1⟩ ≠ some .ja :=
  unverhaeltnismaessig_nie_noe true ⟨.ja, .ja, .ja, .ja, .ja, .ja⟩ ⟨2027, 1, 4⟩ ⟨2027, 2, 1⟩

end AustrianLawLean.NOeGO.Aufsicht
