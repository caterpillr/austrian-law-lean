import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.ARG.Feiertage
import AustrianLawLean.AktG.FormKonzern
import AustrianLawLean.ZPO.Revisionszulaessigkeit502

/-!
# Aktiengesellschaft: Einberufung der Hauptversammlung, Fristen und Unterlagen (§§ 106 bis 108 AktG)

Die **Hauptversammlung** ist die Versammlung der Aktionäre. Zur **Einberufung** (der Einladung) und zu den Unterlagen gibt es zahlreiche Fristen, die vom Tag der
Versammlung zurückgerechnet werden. Dieses Modul rechnet den gemeinsamen Zeitplan: aus dem Tag der Versammlung alle letzten Tage (§§ 106 bis 111 und 118),
dazu die Pflichtangaben der Einberufung, die Wege der Bekanntmachung und die Pflichten zu den Unterlagen. **Werktage** sind Montag bis Freitag ohne gesetzliche
Feiertage (§ 13 Abs 6).

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, AktG (Gesetzesnummer `10002070`): § 106 (`NOR40109243`), § 107 (`NOR40194644`), § 108 (`NOR40277159`). § 107 gilt seit 3. Jänner 2018, § 108 seit 30. Juni 2026; davor geben die Funktionen keine Antwort. § 108 Abs 1 und 2 gilt nach § 262 Abs 48 für Hauptversammlungen nach dem 31. Dezember 2026: die Funktionen dazu nehmen den Tag der Versammlung und antworten davor `none`.

Zitate:
* **§ 106 AktG:**
  * § 106 Satz 1: „Die Einberufung hat zu enthalten:“
  * § 106 Z 1: „die Firma der Gesellschaft sowie die Angabe von Tag, Beginnzeit und Ort der Hauptversammlung;“
  * § 106 Z 2 Satz 1: „gegebenenfalls“
  * § 106 Z 2 lit a: „die Angabe von Tag, Beginnzeit und Ort der Satellitenversammlung (§ 102 Abs. 3 Z 1);“
  * § 106 Z 2 lit b: „Angaben zur Übertragung der Hauptversammlung (§ 102 Abs. 4);“
  * § 106 Z 3: „die vorgeschlagene Tagesordnung; falls ein Gegenstand der Tagesordnung nach Gesetz oder Satzung eine gesonderte Abstimmung der Aktionäre einer oder mehrerer Gattungen von Aktien erfordert, auch die ausdrückliche Ankündigung der gesonderten Abstimmung;“
  * § 106 Z 4: „Angaben über die Möglichkeiten der Aktionäre, gemäß § 108 Abs. 3 bis 5 in die Unterlagen Einsicht zu nehmen und sich diese zu verschaffen, gegebenenfalls die Adresse der Internetseite, auf der diese Unterlagen zugänglich sind;“
  * § 106 Z 5: „bei einer börsenotierten Gesellschaft einen Hinweis auf die Rechte der Aktionäre nach den §§ 109, 110 und 118 sowie die Angabe der Zeitpunkte, bis zu denen diese Rechte ausgeübt werden können; weitergehende Information über diese Rechte sind in der Einberufung nur erforderlich, wenn diese Informationen nicht auf der Internetseite der Gesellschaft zugänglich sind und die Einberufung keinen entsprechenden Hinweis enthält; ein allenfalls erforderlicher Nachweis der Aktionärseigenschaft (§ 10a) ist zu erläutern;“
  * § 106 Z 6: „gegebenenfalls den Nachweisstichtag (§ 111 Abs. 1) und den Hinweis, dass zur Teilnahme an der Hauptversammlung nur berechtigt ist, wer an diesem Stichtag Aktionär ist;“
  * § 106 Z 7 Satz 1: „die Voraussetzungen für die Teilnahme an der Hauptversammlung,“
  * § 106 Z 7 lit a: „jedenfalls die Angabe, an welcher Adresse, in welcher Form und bis zu welchem Zeitpunkt der Gesellschaft Depotbestätigungen, andere Nachweise oder Anmeldungen nach den §§ 111 oder 112 zugehen müssen;“
  * § 106 Z 7 lit b: „gegebenenfalls eine Darstellung der Verfahren zur Fernteilnahme (§ 102 Abs. 3 Z 2), zur Fernabstimmung (§ 126) oder zur Abstimmung per Brief (§ 127); die Einberufung kann sich auf die Angabe eines allfälligen gesonderten Anmeldeerfordernisses gemäß § 111 Abs. 4 und des Zeitpunkts, bis zu dem die Stimmen elektronisch registriert sein oder bei der Gesellschaft einlangen müssen, beschränken, sofern sie einen Hinweis enthält, dass ausführliche Informationen darüber auf der Internetseite der Gesellschaft zugänglich sind;“
  * § 106 Z 8: „Angaben über die Möglichkeit zur Bestellung eines Vertreters (§ 113) und das dabei einzuhaltende Verfahren (§ 114), gegebenenfalls die zu verwendenden Formulare und bei einer börsenotierten Gesellschaft die elektronischen Kommunikationswege für die Übermittlung von Vollmachten;“
  * § 106 Z 9: „bei einer börsenotierten Gesellschaft die Gesamtzahl der Aktien und der Stimmrechte zum Zeitpunkt der Einberufung; falls das Kapital der Gesellschaft in mehrere Aktiengattungen eingeteilt ist, auch die gesonderte Angabe für jede Aktiengattung.“
* **§ 107 AktG:**
  * § 107 Abs 1: „Die Einberufung ist spätestens am 28. Tag vor einer ordentlichen Hauptversammlung (§ 104), ansonsten spätestens am 21. Tag vor der Hauptversammlung bekannt zu machen, sofern die Satzung keine längeren Fristen vorsieht.“
  * § 107 Abs 2 Satz 1: „Die Bekanntmachung der Einberufung hat durch Veröffentlichung gemäß § 18 zu erfolgen.“
  * § 107 Abs 2 Satz 2: „Sind die Aktionäre der Gesellschaft namentlich bekannt, so kann die Hauptversammlung stattdessen mit eingeschriebenem Brief an die der Gesellschaft bekannt gegebene Adresse jedes Aktionärs einberufen werden, wenn dies in der Satzung nicht ausgeschlossen ist; der Tag der Absendung gilt als Tag der Bekanntmachung.“
  * § 107 Abs 2 Satz 3: „Ein Aktionär kann der Gesellschaft stattdessen eine elektronische Postadresse bekannt geben und in die Mitteilung der Einberufung auf diesem Weg einwilligen.“
  * § 107 Abs 3 Satz 1: „Eine börsenotierte Gesellschaft hat die Einberufung auch in einer Form bekannt zu machen, die in nicht diskriminierender Weise einen schnellen Zugang zu ihr gewährleistet.“
  * § 107 Abs 3 Satz 2: „Die Gesellschaft muss sich dafür zumindest eines Mediums bedienen, bei dem davon auszugehen ist, dass es die Informationen in der gesamten Europäischen Union öffentlich verbreitet.“
  * § 107 Abs 3 Satz 3: „Diese Erfordernisse gelten jedenfalls als erfüllt, wenn die Gesellschaft die Einberufung in derselben Weise bekannt macht, wie sie für eine vorgeschriebene Information gemäß § 123 Abs. 4 BörseG 2018 vorgesehen ist.“
  * § 107 Abs 3 Satz 4: „Diese Verpflichtung gilt nicht für eine börsenotierte Gesellschaft, die ausschließlich Namensaktien ausgegeben hat und die Einberufung gemäß Abs. 2 zweiter oder dritter Satz vornimmt.“
  * § 107 Abs 4: „Wenn die Einberufung nicht vom Vorstand oder vom Aufsichtsrat ausgeht, ist sie auch der Gesellschaft zur Kenntnis zu bringen.“
* **§ 108 AktG:**
  * § 108 Abs 1 Satz 1: „Der Vorstand und der Aufsichtsrat haben zu jedem Punkt der Tagesordnung, über den die Hauptversammlung beschließen soll, Vorschläge zur Beschlussfassung zu machen; zu Wahlen in den Aufsichtsrat, zur Beschlussfassung über die Vergütungspolitik sowie zur Bestellung von Abschluss- und Sonderprüfern hat nur der Aufsichtsrat Vorschläge zu machen.“
  * § 108 Abs 1 Satz 2: „Dabei ist auf § 86 Abs. 6a, 7 und 9 sowie auf § 87 Abs. 2a Bedacht zu nehmen.“
  * § 108 Abs 1 Satz 3: „Diese Verpflichtung entfällt, wenn die Hauptversammlung gemäß § 105 Abs. 3 oder Abs. 4 einberufen oder ein Punkt gemäß § 109 auf die Tagesordnung gesetzt wird.“
  * § 108 Abs 2 Satz 1: „In jedem Wahlvorschlag für den Aufsichtsrat ist auch anzugeben, aus wie vielen Mitgliedern sich der Aufsichtsrat bisher zusammengesetzt hat und wie viele Mitglieder nunmehr zu wählen wären, um diese Zahl wieder zu erreichen.“
  * § 108 Abs 2 Satz 2: „In Gesellschaften, auf die § 86 Abs. 6a oder 7 anzuwenden ist, ist zusätzlich anzugeben, wie viele der Sitze im Aufsichtsrat mindestens jeweils von Frauen und Männern besetzt sein müssen, um das Mindestanteilsgebot gemäß § 86 Abs. 6a oder 7 zu erfüllen und ob ein Widerspruch gemäß § 86 Abs. 9 erhoben wurde.“
  * § 108 Abs 2 Satz 3: „Jedem Vorschlag zur Wahl eines Aufsichtsratsmitglieds ist die Erklärung der vorgeschlagenen Person gemäß § 87 Abs. 2 anzuschließen.“
  * § 108 Abs 3 Satz 1: „Die Gesellschaft hat an ihrem Sitz ab dem 21. Tag vor der Hauptversammlung folgende Unterlagen zur Einsicht der Aktionäre aufzulegen oder auf ihrer im Firmenbuch eingetragenen Internetseite zugänglich zu machen:“
  * § 108 Abs 3 Z 1: „die Beschlussvorschläge gemäß Abs. 1, gegebenenfalls mit den Erklärungen gemäß § 87 Abs. 2, sowie jede sonstige für die Aktionäre bestimmte Erläuterung oder Begründung zu einem Punkt der Tagesordnung;“
  * § 108 Abs 3 Z 2: „im Fall der ordentlichen Hauptversammlung (§ 104) die in § 96 Abs. 1 genannten Unterlagen sowie den Bericht des Aufsichtsrats;“
  * § 108 Abs 3 Z 3: „wenn die Hauptversammlung über die Zustimmung zu einem Vertrag beschließen soll, den Entwurf des Vertrags oder dessen wesentlichen Inhalt;“
  * § 108 Abs 3 Z 4: „alle sonstigen Berichte und Unterlagen, die der Hauptversammlung vorzulegen sind.“
  * § 108 Abs 4 Satz 1: „Eine börsenotierte Gesellschaft hat ab dem 21. Tag vor der Hauptversammlung folgende Informationen auf ihrer im Firmenbuch eingetragenen Internetseite zugänglich zu machen:“
  * § 108 Abs 4 Z 1: „die Einberufung gemäß § 106;“
  * § 108 Abs 4 Z 2: „die Unterlagen gemäß Abs. 3;“
  * § 108 Abs 4 Z 3: „die Formulare für die Erteilung und den Widerruf einer Vollmacht (§ 114) sowie gegebenenfalls für die Fernabstimmung (§ 126) und die Abstimmung per Brief (§ 127);“
  * § 108 Abs 4 Z 4: „die Vergütungspolitik sowie den Vergütungsbericht.“
  * § 108 Abs 4 Schlussteil: „Diese Informationen müssen bis zum Ablauf eines Monats nach der Hauptversammlung durchgehend auf der Internetseite zugänglich sein.“
  * § 108 Abs 5 Satz 1: „Eine nicht börsenotierte Gesellschaft hat jedem Aktionär auf Verlangen unverzüglich und kostenlos eine Abschrift der in Abs. 3 genannten Unterlagen zu erteilen; jeder Aktionär kann auch verlangen, dass ihm die Einberufung und eine Abschrift der Unterlagen gemäß Abs. 3 spätestens am 21. Tag vor der Hauptversammlung durch eingeschriebenen Brief oder im Weg der elektronischen Post an die der Gesellschaft bekannt gegebene Adresse übersendet werden.“
  * § 108 Abs 5 Satz 2: „Diese Verpflichtungen entfallen, wenn die Gesellschaft diese Unterlagen auf ihrer im Firmenbuch eingetragenen Internetseite zugänglich macht.“
  * § 108 Abs 5 Satz 3: „Für die Dauer des Zugänglichmachens gilt Abs. 4 sinngemäß.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen (24. Dezember 2026), `--gericht Justiz`, nur Rechtssätze: ‚AktG §106‘ zwei Treffer, ‚AktG §107‘ drei, ‚AktG §108‘ drei; Themensuche ‚Einberufungsfrist UND Hauptversammlung‘
ohne Rechtssatz, fünf Entscheidungstexte (keiner zum Zählen der Tage). Die Treffer beziehen sich auf die Fassungen vor dem 1. August 2009, die anders nummeriert waren
(der frühere § 106 ist im Wesentlichen der heutige § 105, der frühere § 107 Abs 3 betraf die Teilnahme, heute § 111):

* **OGH RS0115320** und **RS0115322** (6Ob35/01t), zum früheren § 106 (Einberufungsverlangen der Minderheit): nicht verwendet.
* **OGH RS0121477**, **RS0121479**, **RS0121481** (4Ob101/06s), zum früheren § 107 Abs 3: nicht für §§ 106 bis 108 verwendet; RS0121481 wird bei §§ 118 behandelt.
* **OGH RS0117441** (3Ob7/02d), zum früheren § 108 (Leitung der Versammlung): nicht verwendet.

Zu §§ 106 bis 108 in der heutigen Fassung wurde in diesen Abfragen keine Entscheidung gefunden.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* `tagVorVersammlung`: Das Gesetz sagt ‚am 28. Tag vor der Hauptversammlung‘ und definiert nur den Werktag (§ 13 Abs 6). Gelesen wird: Der Tag der Versammlung zählt nicht mit. Ob eine
  auf einen Sonntag oder Feiertag zurückgerechnete Tagesfrist auf den Werktag davor rückt, regelt das Gesetz nicht; § 903 ABGB und Art 5 EuFrÜb verschieben
  nur Fristen, die vorwärts laufen. Das Ergebnis bleibt darum offen zwischen dem rechnerischen Tag und dem davor liegenden Tag, der kein Sonntag oder Feiertag ist; ein Samstag
  wird dabei nicht übersprungen. Entscheidungen dazu wurden nicht gefunden.
* `bekanntmachungstag107`: Für Brief und Veröffentlichung bestimmt das Gesetz den Tag der Bekanntmachung, für die elektronische Post nicht. Die Funktion gibt dort keinen Tag aus.
* `internetBis108`: ‚Bis zum Ablauf eines Monats nach der Hauptversammlung‘ ist nach § 902 ABGB als Tag mit derselben Zahl gerechnet; eine Verschiebung an freien Tagen ist bei
  bloßem Zeitablauf nicht angenommen.
* `pflichtangaben106`: Die weitergehende Information ist nach Z 5 ‚nur erforderlich, wenn‘ sie nicht im Netz zugänglich ist und die Einberufung keinen Hinweis enthält; gerechnet
  wird sie genau dann als Angabe. Ob der Nachweis der Aktionärseigenschaft nur bei Börsennotierung zu erläutern ist, lässt die Gliederung offen; gerechnet wird er nur dort.

## Befunde

* **Die Hauptversammlung muss früh genug angekündigt werden (`einberufungstage107_beispiele`):** 28 Tage vorher bei der ordentlichen, 21 bei einer außerordentlichen; die Satzung darf nur verlängern.
* **Fällt der berechnete Tag auf einen Sonn- oder Feiertag, ist er offen (`einberufung_grenze107`).** Sicher rechtzeitig ist nur, wer spätestens am vorangehenden Tag handelt, der kein Sonn- oder Feiertag ist.
* **Ein Kalender für alles (`zeitplan_beispiel`):** Aus dem Tag der Versammlung folgen Unterlagen (21 Tage vorher), Tagesordnungsanträge, Nachweisstichtag (10 Tage vorher), Beschlussvorschläge (7 Werktage), Depotbestätigung (3 Werktage) und Fragen und Antworten im Netz (7 Tage).
* **Der Samstag ist kein Werktag (`werktag_beispiele_13`, `werktage_zaehlen_13`):** Bei Werktagsfristen wird er übersprungen.
* **Manche Angaben gibt es nur bei bestimmten Gesellschaften (`angaben_beispiele106`):** Börsenotierte Gesellschaften müssen unter anderem Rechte, Vollmachtswege und die Zahl der Aktien nennen.
* **Brief nur an namentlich bekannte Aktionäre (`wege_beispiele107`):** Sonst wird gemäß § 18 veröffentlicht; die elektronische Post braucht eine Einwilligung.

**Annahmen:** (1) Die Satzungsfristen und die Einstufung als ordentliche Versammlung sind Eingaben. (2) Feiertage nach § 7 Abs 2 ARG; der Karfreitag ist keiner. (3) Die Fassung wird nach dem Tag der Bekanntmachung oder der Handlung gewählt, außer bei § 108 Abs 1 und 2 (Tag der Versammlung).

## Nicht modelliert

* Folgen verspäteter oder unvollständiger Einberufung (§§ 195 ff, Paket 6) und frühere Fassungen der §§ 107 und 108.
* @nicht-modelliert p106/z2/satz1: Bloßes Wort „gegebenenfalls“, als Bedingung in `pflichtangaben106` erfasst.
* @nicht-modelliert p108/abs1/satz2: Pflicht zur Bedachtnahme auf §§ 86 Abs 6a, 7, 9 und 87 Abs 2a beim Vorschlag; ein Prüfungsmaßstab, keine eigene Rechtsfolge in diesem Paket.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 106–108 AktG | `einberufungstage107_beispiele`, `zeitplan_beispiel`, `angaben_beispiele106`, `wege_beispiele107`, `verbreitung_beispiele107`, `vorschlaege_beispiele108`, `unterlagen_beispiele108`

namespace AustrianLawLean.AktG.EinberufungFristen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Ende Fristfunktion argKalender)
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-- Eine Antwort nur ab dem Beginn der gelesenen Fassung `ab`, davor `none`. -/
def seitTag {α : Type} (ab tag : Datum) (x : α) : Option α := if Datum.lt tag ab then none else some x

/-- Beginn der gelesenen Fassungen der Hauptversammlung nach dem Aktienrechts-Änderungsgesetz 2009. -/
def fassungHV2009 : Datum := ⟨2009, 8, 1⟩
/-- Beginn der gelesenen Fassung des § 107. -/
def fassung107 : Datum := ⟨2018, 1, 3⟩
/-- Beginn der gelesenen Fassung des § 108. -/
def fassung108 : Datum := ⟨2026, 6, 30⟩
/-- § 262 Abs 48: § 108 Abs 1 und 2 sowie § 110 Abs 2 gelten für Hauptversammlungen nach dem 31. Dezember 2026. -/
def versammlungen2027 : Datum := ⟨2027, 1, 1⟩

/-! ## Werktage und Rückwärtszählen (§ 13 Abs 6) -/

/-- **§ 13 Abs 6 AktG:** Werktag ist Montag bis Freitag ohne gesetzlichen Feiertag (§ 7 Abs 2 ARG); der Samstag ist kein Werktag. Der Karfreitag ist kein
    gesetzlicher Feiertag und zählt mit. Dieselbe Regel wie `FormKonzern.werktag13` (Satz `werktag_wie_13`), mit dem Kalender aller Jahre. -/
def werktagAktG (t : Nat) : Bool := AktG.FormKonzern.werktagKern13 (argKalender .offen) t

/-- Zählt `n` Werktage (§ 13 Abs 6) vor dem Tag `t` zurück; `t` selbst zählt nicht. Höchstens `fuel` Schritte (Termination). -/
def werktagVorFuel : Nat → Nat → Nat → Nat
  | 0, _, t => t
  | _ + 1, 0, t => t
  | n + 1, f + 1, t =>
    if werktagAktG (t - 1) then werktagVorFuel n f (t - 1) else werktagVorFuel (n + 1) f (t - 1)

/-- Der `n`-te Werktag (§ 13 Abs 6) vor dem Tag `t`. -/
def werktagVor (n t : Nat) : Nat := werktagVorFuel n (7 * n + 14) t

/-- Zählt `n` Werktage nach dem Tag `t` weiter; `t` selbst zählt nicht. -/
def werktagNachFuel : Nat → Nat → Nat → Nat
  | 0, _, t => t
  | _ + 1, 0, t => t
  | n + 1, f + 1, t =>
    if werktagAktG (t + 1) then werktagNachFuel n f (t + 1) else werktagNachFuel (n + 1) f (t + 1)

/-- Der `n`-te Werktag (§ 13 Abs 6) nach dem Tag `t`. -/
def werktagNach (n t : Nat) : Nat := werktagNachFuel n (7 * n + 14) t

/-- **‚am …ten Tag vor der Hauptversammlung‘:** der Tag `hv - tage` (der Tag der Versammlung zählt nicht mit). Als zurückberechnete Frist offen zwischen dem
    rechnerischen Tag und dem vorangehenden Tag, der kein Sonntag oder Feiertag ist (auch ein Samstag), wenn der rechnerische auf einen solchen fällt (`Fristfunktion.rueckwaerts`, Art 5 EuFrÜb gilt nicht rückwärts). -/
def tagVorVersammlung (k : Fristkalender) (tage hv : Nat) : Ende := Fristfunktion.rueckwaerts.ende k (hv - tage)

/-! ## Die Fristen der Hauptversammlung -/

/-- **§ 107 Abs 1:** Zahl der Tage vor der Versammlung: 28 bei der ordentlichen, sonst 21; nur eine längere Satzungsfrist ersetzt sie.
    * @key p107/abs1 -/
def einberufungsTage107 (ordentlich : Bool) (satzungTage : Option Nat) : Nat :=
  let gesetz := if ordentlich then 28 else 21
  match satzungTage with
  | some s => max s gesetz
  | none => gesetz

/-- **§ 107 Abs 1:** Spätester Tag der Bekanntmachung der Einberufung. -/
def einberufungsEnde107 (k : Fristkalender) (tag : Datum) (hv : Nat) (ordentlich : Bool) (satzungTage : Option Nat) : Option Ende :=
  seitTag fassung107 tag (tagVorVersammlung k (einberufungsTage107 ordentlich satzungTage) hv)

/-- **§ 107 Abs 1:** Ist die Einberufung am Tag `bekannt` rechtzeitig bekannt gemacht?
    * @key p107/abs1 -/
def einberufungRechtzeitig107 (k : Fristkalender) (tag : Datum) (bekannt hv : Nat) (ordentlich : Bool) (satzungTage : Option Nat) : Option Wertung :=
  (einberufungsEnde107 k tag hv ordentlich satzungTage).map (fun e => e.rechtzeitig bekannt)

/-- Wie die Einberufung bekannt gemacht wird (§ 107 Abs 2). -/
inductive Weg107 where
  /-- Veröffentlichung gemäß § 18. -/
  | veroeffentlichung
  /-- Eingeschriebener Brief an die bekannt gegebene Adresse jedes Aktionärs. -/
  | brief
  /-- Elektronische Post. -/
  | elektronisch
  deriving DecidableEq, Repr

/-- **§ 107 Abs 2:** Welcher Weg steht offen? Veröffentlichung immer; Brief nur bei namentlich bekannten Aktionären, wenn die Satzung ihn nicht ausschließt;
    elektronisch nur, wenn der Aktionär eine Adresse bekannt gegeben und eingewilligt hat.
    * @key p107/abs2/satz1
    * @key p107/abs2/satz2
    * @key p107/abs2/satz3 -/
def wegZulaessig107 (tag : Datum) (w : Weg107) (aktionaereNamentlichBekannt satzungSchliesstBriefAus einwilligungElektronisch : Bool) : Option Ausgang :=
  seitTag fassung107 tag (match w with
    | .veroeffentlichung => .besteht
    | .brief => if aktionaereNamentlichBekannt && !satzungSchliesstBriefAus then .besteht else .ausgeschlossen
    | .elektronisch => if einwilligungElektronisch then .besteht else .ausgeschlossen)

/-- **§ 107 Abs 2 Satz 1 und 2:** Als Tag der Bekanntmachung gilt beim Brief der Tag der Absendung; bei Veröffentlichung der Tag der Veröffentlichung. Für die
    elektronische Post nennt der Text keinen Tag (`none`).
    * @key p107/abs2/satz2 -/
def bekanntmachungstag107 (tag : Datum) (w : Weg107) (veroeffentlicht abgesendet : Nat) : Option Nat :=
  if Datum.lt tag fassung107 then none else
    match w with
    | .veroeffentlichung => some veroeffentlicht
    | .brief => some abgesendet
    | .elektronisch => none

/-- **§ 107 Abs 3 Satz 1, 2 und 4:** Muss die börsenotierte Gesellschaft die Einberufung auch europaweit verbreiten? Nicht, wenn sie nur Namensaktien ausgegeben
    hat und nach Abs 2 Satz 2 oder 3 einberuft.
    * @key p107/abs3/satz1
    * @key p107/abs3/satz4 -/
def euVerbreitungPflicht107 (tag : Datum) (boersenotiert nurNamensaktien : Bool) (w : Weg107) : Option Ausgang :=
  seitTag fassung107 tag (
    if !boersenotiert then .nichtGeregelt
    else if nurNamensaktien && (w = .brief || w = .elektronisch) then .ausgeschlossen
    else .besteht)

/-- **§ 107 Abs 3 Satz 2 und 3:** Sind die Erfordernisse erfüllt? Ein nicht diskriminierender, schneller Zugang über ein Medium, das in der ganzen Union verbreitet,
    oder ‚in derselben Weise‘ wie eine vorgeschriebene Information nach § 123 Abs 4 BörseG 2018 (dann jedenfalls).
    * @key p107/abs3/satz2
    * @key p107/abs3/satz3 -/
def verbreitungErfuellt107 (tag : Datum) (nichtDiskriminierendSchnell : Wertung) (mediumUnionsweit : Wertung) (wieBoerseG : Bool) : Option Wertung :=
  seitTag fassung107 tag (if wieBoerseG then .ja else Wertung.und nichtDiskriminierendSchnell mediumUnionsweit)

/-- **§ 107 Abs 4:** Geht die Einberufung weder vom Vorstand noch vom Aufsichtsrat aus, ist sie auch der Gesellschaft zur Kenntnis zu bringen.
    * @key p107/abs4 -/
def gesellschaftInKenntnisSetzen107 (tag : Datum) (vonVorstand vonAufsichtsrat : Bool) : Option Ausgang :=
  seitTag fassung107 tag (if vonVorstand || vonAufsichtsrat then .nichtGeregelt else .besteht)

/-! ## Der Zeitplan -/

/-- Alle letzten Tage zu einer Hauptversammlung am Tag `hv` (Tage seit 1. 1. 2000). -/
structure Zeitplan where
  /-- § 107 Abs 1: Bekanntmachung der Einberufung (28 oder 21 Tage, Satzung länger). -/
  einberufung : Ende
  /-- § 108 Abs 3 und 4: Unterlagen liegen auf bzw. stehen im Netz ab diesem Tag. -/
  unterlagenAb : Nat
  /-- § 109 Abs 2: Zugang eines Tagesordnungsverlangens (21. oder 19. Tag). -/
  tagesordnungsantrag : Ende
  /-- § 109 Abs 2 Satz 2: Bekanntmachung der ergänzten Tagesordnung (14. Tag). -/
  ergaenzteTagesordnung : Ende
  /-- § 111 Abs 1: Nachweisstichtag, Ende des zehnten Tages. -/
  nachweisstichtag : Nat
  /-- § 110 Abs 1: Zugang von Beschlussvorschlägen (siebenter Werktag). -/
  beschlussvorschlag : Nat
  /-- §§ 111 Abs 2 und 3, 112 Abs 3: Depotbestätigung, Anmeldung (dritter Werktag). -/
  depotbestaetigungAnmeldung : Nat
  /-- § 118 Abs 4: Fragen und Antworten müssen spätestens seit diesem Tag im Netz sein (siebenter Tag). -/
  fragenUndAntwortenAb : Nat
  deriving DecidableEq, Repr

/-- **Zeitplan zur Hauptversammlung** (§§ 107 bis 118): aus dem Tag der Versammlung alle letzten Tage. Nachweisstichtag, Depotbestätigung und Beschlussvorschläge betreffen die börsennotierte
    Gesellschaft (§§ 110, 111; bei anderen nur nach Satzung). Ab der Fassung des § 108 (30. Juni 2026). -/
def zeitplan (k : Fristkalender) (tag : Datum) (hv : Nat) (ordentlich : Bool) (satzungTage : Option Nat) : Option Zeitplan :=
  seitTag fassung108 tag
    { einberufung := tagVorVersammlung k (einberufungsTage107 ordentlich satzungTage) hv
      unterlagenAb := hv - 21
      tagesordnungsantrag := tagVorVersammlung k (if ordentlich then 21 else 19) hv
      ergaenzteTagesordnung := tagVorVersammlung k 14 hv
      nachweisstichtag := hv - 10
      beschlussvorschlag := werktagVor 7 hv
      depotbestaetigungAnmeldung := werktagVor 3 hv
      fragenUndAntwortenAb := hv - 7 }

/-! ## Inhalt der Einberufung (§ 106) -/

/-- Die Angaben des § 106 (bei mehreren Gattungen gesondert). -/
inductive Angabe106 where
  | firmaTagBeginnzeitOrt
  | satellitenversammlung
  | uebertragung
  | tagesordnung
  | gesonderteAbstimmung
  | einsichtsmoeglichkeiten
  | internetadresseDerUnterlagen
  | rechteUndZeitpunkte
  | weitergehendeRechteinformation
  | nachweisErlaeutern
  | nachweisstichtagMitHinweis
  | teilnahmeAdresseFormZeitpunkt
  | verfahrenElektronischUndBrief
  | vertreterBestellungUndVerfahren
  | formulare
  | elektronischeWegeFuerVollmachten
  | gesamtzahlAktienUndStimmrechte
  | gesondertJeGattung
  deriving DecidableEq, Repr

/-- Die Lage, aus der sich die bedingten Angaben ergeben. -/
structure Lage106 where
  boersenotiert : Bool
  satellitenversammlung : Bool
  uebertragung : Bool
  gesonderteAbstimmungNoetig : Bool
  unterlagenImNetz : Bool
  /-- Die weitergehende Information über die Aktionärsrechte ist auf der Internetseite der Gesellschaft zugänglich. -/
  rechteImNetz : Bool
  /-- Die Einberufung weist darauf hin. -/
  einberufungWeistDaraufHin : Bool
  nachweisErforderlich : Bool
  nachweisstichtagGilt : Bool
  fernteilnahmeFernabstimmungOderBrief : Bool
  formulareVorgesehen : Bool
  mehrereGattungen : Bool

/-- **§ 106:** Welche Angaben muss diese Einberufung enthalten?
    * @key p106/t1/satz1
    * @key p106/z1
    * @key p106/z2/satz1
    * @key p106/z2/lita
    * @key p106/z2/litb
    * @key p106/z3
    * @key p106/z4
    * @key p106/z5
    * @key p106/z6
    * @key p106/z7/satz1
    * @key p106/z7/lita
    * @key p106/z7/litb
    * @key p106/z8
    * @key p106/z9 -/
def pflichtangaben106 (l : Lage106) : List Angabe106 :=
  [.firmaTagBeginnzeitOrt]
    ++ (if l.satellitenversammlung then [.satellitenversammlung] else [])
    ++ (if l.uebertragung then [.uebertragung] else [])
    ++ [.tagesordnung]
    ++ (if l.gesonderteAbstimmungNoetig then [.gesonderteAbstimmung] else [])
    ++ [.einsichtsmoeglichkeiten]
    ++ (if l.unterlagenImNetz then [.internetadresseDerUnterlagen] else [])
    ++ (if l.boersenotiert then
          [.rechteUndZeitpunkte] ++ (if !l.rechteImNetz && !l.einberufungWeistDaraufHin then [.weitergehendeRechteinformation] else [])
        else [])
    ++ (if l.boersenotiert && l.nachweisErforderlich then [.nachweisErlaeutern] else [])
    ++ (if l.nachweisstichtagGilt then [.nachweisstichtagMitHinweis] else [])
    ++ [.teilnahmeAdresseFormZeitpunkt]
    ++ (if l.fernteilnahmeFernabstimmungOderBrief then [.verfahrenElektronischUndBrief] else [])
    ++ [.vertreterBestellungUndVerfahren]
    ++ (if l.formulareVorgesehen then [.formulare] else [])
    ++ (if l.boersenotiert then [.elektronischeWegeFuerVollmachten, .gesamtzahlAktienUndStimmrechte] else [])
    ++ (if l.boersenotiert && l.mehrereGattungen then [.gesondertJeGattung] else [])

/-- **§ 106:** Welche Pflichtangaben fehlen (ab 1. August 2009)? -/
def fehlendeAngaben106 (tag : Datum) (l : Lage106) (enthalten : List Angabe106) : Option (List Angabe106) :=
  seitTag fassungHV2009 tag ((pflichtangaben106 l).filter (fun a => !enthalten.contains a))

/-! ## Informationen bereitstellen (§ 108) -/

/-- Wozu ein Vorschlag zur Beschlussfassung gemacht wird (§ 108 Abs 1). -/
inductive Gegenstand108 where
  | wahlAufsichtsrat
  | verguetungspolitik
  | abschlussOderSonderpruefer
  | anderer
  deriving DecidableEq, Repr

/-- Die Organe, die Vorschläge machen müssen. -/
inductive Organ108 where
  | vorstand
  | aufsichtsrat
  deriving DecidableEq, Repr

/-- **§ 108 Abs 1 Satz 1 und 3:** Wer muss zu einem Punkt mit Beschlussfassung einen Vorschlag machen? Bei Aufsichtsratswahlen, Vergütungspolitik und Prüfern nur der
    Aufsichtsrat. `versammlung` ist der Tag der Hauptversammlung: § 108 Abs 1 und 2 gilt für Versammlungen nach dem 31. Dezember 2026 (§ 262 Abs 48), davor `none`. Die Pflicht entfällt (leere Liste), wenn die Versammlung nach § 105 Abs 3 oder 4 einberufen oder der Punkt nach § 109 aufgenommen wurde.
    * @key p108/abs1/satz1
    * @key p108/abs1/satz3 -/
def vorschlagendeOrgane108 (versammlung : Datum) (g : Gegenstand108) (einberufenNach105Abs3oder4 nach109Aufgenommen : Bool) : Option (List Organ108) :=
  seitTag versammlungen2027 versammlung (
    if einberufenNach105Abs3oder4 || nach109Aufgenommen then []
    else match g with
      | .anderer => [.vorstand, .aufsichtsrat]
      | _ => [.aufsichtsrat])

/-- **§ 108 Abs 2 Satz 1:** Wie viele Mitglieder wären zu wählen, um die bisherige Zahl wieder zu erreichen? Ab dem Versammlungstag 1. Jänner 2027 (§ 262 Abs 48).
    * @key p108/abs2/satz1
    * @key p262/abs48/satz4 -/
def zuWaehlen108 (versammlung : Datum) (bisher verbleibend : Nat) : Option Nat := seitTag versammlungen2027 versammlung (bisher - verbleibend)

/-- Angaben eines Wahlvorschlags (§ 108 Abs 2). -/
inductive Wahlangabe108 where
  | bisherigeZahl
  | zuWaehlendeZahl
  | mindestsitzeUndWiderspruch
  | erklaerungDerPerson
  deriving DecidableEq, Repr

/-- **§ 108 Abs 2:** Was fehlt in einem Wahlvorschlag? Die Mindestsitze und der Widerspruch nach § 86 Abs 9 nur in Gesellschaften mit Mindestanteilsgebot.
    Für Versammlungen ab dem 1. Jänner 2027 (§ 262 Abs 48), davor `none`.
    * @key p108/abs2/satz2
    * @key p108/abs2/satz3 -/
def fehlendeWahlangaben108 (versammlung : Datum) (mindestanteilsgebot : Bool) (enthalten : List Wahlangabe108) : Option (List Wahlangabe108) :=
  seitTag versammlungen2027 versammlung (
    ([.bisherigeZahl, .zuWaehlendeZahl] ++ (if mindestanteilsgebot then [.mindestsitzeUndWiderspruch] else []) ++ [.erklaerungDerPerson]
      : List Wahlangabe108).filter (fun a => !enthalten.contains a))

/-- Unterlagen der Aktionärsinformation (§ 108 Abs 3 und 4). -/
inductive Unterlage108 where
  | beschlussvorschlaege
  | unterlagen96UndBericht
  | vertragsentwurf
  | sonstigeBerichte
  | einberufung
  | vollmachtsformulare
  | verguetungspolitikUndBericht
  deriving DecidableEq, Repr

/-- **§ 108 Abs 3:** Was muss ab dem 21. Tag zur Einsicht aufliegen oder im Netz stehen?
    * @key p108/abs3/satz1
    * @key p108/abs3/z1
    * @key p108/abs3/z2
    * @key p108/abs3/z3
    * @key p108/abs3/z4 -/
def unterlagen108Abs3 (ordentlich vertragZurZustimmung : Bool) : List Unterlage108 :=
  [.beschlussvorschlaege] ++ (if ordentlich then [.unterlagen96UndBericht] else []) ++ (if vertragZurZustimmung then [.vertragsentwurf] else [])
    ++ [.sonstigeBerichte]

/-- **§ 108 Abs 4:** Was eine börsenotierte Gesellschaft zusätzlich auf ihrer Internetseite zugänglich machen muss (für andere nichts).
    * @key p108/abs4/satz1
    * @key p108/abs4/z1
    * @key p108/abs4/z2
    * @key p108/abs4/z3
    * @key p108/abs4/z4 -/
def internetUnterlagen108Abs4 (tag : Datum) (boersenotiert ordentlich vertragZurZustimmung : Bool) : Option (List Unterlage108) :=
  seitTag fassung108 tag (
    if boersenotiert then
      [.einberufung] ++ unterlagen108Abs3 ordentlich vertragZurZustimmung ++ [.vollmachtsformulare, .verguetungspolitikUndBericht]
    else [])

/-- **§ 108 Abs 4 Schlussteil:** Bis wann die Informationen durchgehend im Netz bleiben müssen: Ablauf eines Monats nach der Versammlung (§ 902 ABGB:
    Tag mit derselben Zahl, `Datum.plusMonate`). Nach Abs 5 Satz 3 gilt das sinngemäß für die Dauer, in der eine nicht börsennotierte Gesellschaft die
    Unterlagen auf ihrer Internetseite zugänglich macht, um die Abschrift zu ersparen.
    * @key p108/abs4/s1
    * @key p108/abs5/satz3 -/
def internetBis108 (tag : Datum) (versammlung : Datum) : Option Datum := seitTag fassung108 tag (Datum.plusMonate versammlung 1)

/-- **§ 108 Abs 5:** Muss eine nicht börsenotierte Gesellschaft auf Verlangen eine Abschrift erteilen? Entfällt, wenn die Unterlagen im Netz stehen.
    * @key p108/abs5/satz1
    * @key p108/abs5/satz2 -/
def abschriftPflicht108 (tag : Datum) (boersenotiert verlangt imNetzZugaenglich : Bool) : Option Ausgang :=
  seitTag fassung108 tag (
    if boersenotiert || !verlangt then .nichtGeregelt else if imNetzZugaenglich then .ausgeschlossen else .besteht)

/-- Ergebnis zur Übersendung auf Verlangen (§ 108 Abs 5). -/
inductive Uebersendung108 where
  /-- Börsennotiert oder nicht verlangt: Abs 5 regelt keine Übersendung. -/
  | nichtGeregelt
  /-- Die Unterlagen stehen im Netz (Satz 2). -/
  | entfaellt
  /-- Übersendung bis zu diesem Tag. -/
  | bis (e : Ende)
  deriving DecidableEq, Repr

/-- **§ 108 Abs 5 Satz 1, zweiter Halbsatz, und Satz 2:** Bis wann müssen Einberufung und Abschrift übersendet werden? Nur bei der nicht börsennotierten
    Gesellschaft, auf Verlangen und solange die Unterlagen nicht auf der Internetseite stehen: spätestens am 21. Tag vor der Versammlung.
    * @key p108/abs5/satz1
    * @key p108/abs5/satz2 -/
def uebersendungsEnde108 (k : Fristkalender) (tag : Datum) (hv : Nat) (boersenotiert verlangt imNetzZugaenglich : Bool) : Option Uebersendung108 :=
  seitTag fassung108 tag (
    if boersenotiert || !verlangt then .nichtGeregelt
    else if imNetzZugaenglich then .entfaellt else .bis (tagVorVersammlung k 21 hv))

/-! ## Sätze -/

/-- **Die Tagesfristen an einem Beispiel:** ordentliche Hauptversammlung am Donnerstag, 24. Juni 2027: Der 28. Tag davor ist der 27. Mai 2027
    (Fronleichnam), darum offen zwischen Mittwoch 26. und Donnerstag 27. Mai; eine außerordentliche braucht nur 21 Tage; eine längere Satzungsfrist gilt,
    eine kürzere nicht. -/
theorem einberufungstage107_beispiele :
    einberufungsTage107 true none = 28 ∧ einberufungsTage107 false none = 21 ∧ einberufungsTage107 true (some 35) = 35 ∧
    einberufungsTage107 true (some 14) = 28 ∧ einberufungsTage107 false (some 28) = 28 ∧ einberufungsTage107 false (some 7) = 21 := by decide

/-- **§ 13 Abs 6:** Samstag (12. Juni 2027), Sonntag und der Feiertag 27. Mai sind keine Werktage, Freitag 11. Juni schon; der Karfreitag (26. März 2027)
    ist Werktag. -/
theorem werktag_beispiele_13 :
    werktagAktG (Datum.toTag ⟨2027, 6, 11⟩) = true ∧ werktagAktG (Datum.toTag ⟨2027, 6, 12⟩) = false ∧
    werktagAktG (Datum.toTag ⟨2027, 6, 13⟩) = false ∧ werktagAktG (Datum.toTag ⟨2027, 5, 27⟩) = false ∧
    werktagAktG (Datum.toTag ⟨2027, 3, 26⟩) = true ∧ werktagAktG (Datum.toTag ⟨2027, 6, 14⟩) = true := by decide

/-- **Dritter, siebenter Werktag vorher und zweiter Werktag danach:** Hauptversammlung am Montag, 14. Juni 2027: Der dritte Werktag davor ist Mittwoch, 9. Juni,
    der siebente Donnerstag, 3. Juni; zwei Werktage nach Freitag, 4. Juni, ist Dienstag, 8. Juni. -/
theorem werktage_zaehlen_13 :
    werktagVor 3 (Datum.toTag ⟨2027, 6, 14⟩) = Datum.toTag ⟨2027, 6, 9⟩ ∧
    werktagVor 7 (Datum.toTag ⟨2027, 6, 14⟩) = Datum.toTag ⟨2027, 6, 3⟩ ∧
    werktagNach 2 (Datum.toTag ⟨2027, 6, 4⟩) = Datum.toTag ⟨2027, 6, 8⟩ ∧
    werktagVor 1 (Datum.toTag ⟨2027, 5, 28⟩) = Datum.toTag ⟨2027, 5, 26⟩ ∧ werktagVor 0 100 = 100 ∧ werktagNach 0 100 = 100 := by decide

/-- **Zeitplan am Beispiel** (ordentliche Versammlung am Donnerstag, 24. Juni 2027): Einberufung offen zwischen 26. und 27. Mai; Nachweisstichtag 14. Juni;
    Unterlagen ab 3. Juni; Depotbestätigung bis Montag, 21. Juni; Beschlussvorschläge bis Dienstag, 15. Juni; Fragen und Antworten spätestens seit 17. Juni. -/
theorem zeitplan_beispiel :
    zeitplan (argKalender .offen) ⟨2027, 5, 1⟩ (Datum.toTag ⟨2027, 6, 24⟩) true none = some
      { einberufung := .offen (Datum.toTag ⟨2027, 5, 26⟩) (Datum.toTag ⟨2027, 5, 27⟩)
        unterlagenAb := Datum.toTag ⟨2027, 6, 3⟩
        tagesordnungsantrag := .am (Datum.toTag ⟨2027, 6, 3⟩)
        ergaenzteTagesordnung := .am (Datum.toTag ⟨2027, 6, 10⟩)
        nachweisstichtag := Datum.toTag ⟨2027, 6, 14⟩
        beschlussvorschlag := Datum.toTag ⟨2027, 6, 15⟩
        depotbestaetigungAnmeldung := Datum.toTag ⟨2027, 6, 21⟩
        fragenUndAntwortenAb := Datum.toTag ⟨2027, 6, 17⟩ } := by decide

/-- **Außerordentliche Versammlung und Grenzen der Fassung:** 19 statt 21 Tage für das Tagesordnungsverlangen; am 30. Juni 2026 gibt es den Plan, am 29. nicht. -/
theorem zeitplan_fassung108 :
    (zeitplan (argKalender .offen) fassung108 (Datum.toTag ⟨2027, 6, 24⟩) false none).map (fun p => p.tagesordnungsantrag)
      = some (.am (Datum.toTag ⟨2027, 6, 5⟩)) ∧
    zeitplan (argKalender .offen) ⟨2026, 6, 29⟩ 9671 true none = none := by decide

/-- **Einberufung rechtzeitig:** Am 26. Mai ja, am 28. Mai nein, am 27. Mai (Feiertag) offen; davor gibt es die Antwort nicht. -/
theorem einberufung_grenze107 :
    einberufungRechtzeitig107 (argKalender .offen) ⟨2027, 5, 1⟩ (Datum.toTag ⟨2027, 5, 26⟩) (Datum.toTag ⟨2027, 6, 24⟩) true none = some .ja ∧
    einberufungRechtzeitig107 (argKalender .offen) ⟨2027, 5, 1⟩ (Datum.toTag ⟨2027, 5, 27⟩) (Datum.toTag ⟨2027, 6, 24⟩) true none = some .offen ∧
    einberufungRechtzeitig107 (argKalender .offen) ⟨2027, 5, 1⟩ (Datum.toTag ⟨2027, 5, 28⟩) (Datum.toTag ⟨2027, 6, 24⟩) true none = some .nein ∧
    einberufungRechtzeitig107 (argKalender .offen) ⟨2018, 1, 2⟩ 100 1000 true none = none ∧
    (einberufungsEnde107 (argKalender .offen) fassung107 (Datum.toTag ⟨2027, 6, 24⟩) false none).isSome = true := by decide

/-- **Wege der Bekanntmachung** (§ 107 Abs 2): Brief nur bei namentlich bekannten Aktionären ohne Ausschluss in der Satzung; der Brieftag ist der Tag der
    Absendung, für die elektronische Post nennt das Gesetz keinen Tag. -/
theorem wege_beispiele107 :
    wegZulaessig107 fassung107 .veroeffentlichung false true false = some .besteht ∧
    wegZulaessig107 fassung107 .brief true false false = some .besteht ∧ wegZulaessig107 fassung107 .brief true true false = some .ausgeschlossen ∧
    wegZulaessig107 fassung107 .brief false false false = some .ausgeschlossen ∧
    wegZulaessig107 fassung107 .elektronisch false false true = some .besteht ∧
    wegZulaessig107 fassung107 .elektronisch true false false = some .ausgeschlossen ∧
    wegZulaessig107 ⟨2018, 1, 2⟩ .brief true false false = none ∧
    bekanntmachungstag107 fassung107 .veroeffentlichung 10 8 = some 10 ∧ bekanntmachungstag107 fassung107 .brief 10 8 = some 8 ∧
    bekanntmachungstag107 fassung107 .elektronisch 10 8 = none ∧ bekanntmachungstag107 ⟨2018, 1, 2⟩ .brief 10 8 = none := by decide

/-- **Europaweite Verbreitung** (§ 107 Abs 3 und 4). -/
theorem verbreitung_beispiele107 :
    euVerbreitungPflicht107 fassung107 true false .brief = some .besteht ∧
    euVerbreitungPflicht107 fassung107 true true .brief = some .ausgeschlossen ∧
    euVerbreitungPflicht107 fassung107 true true .elektronisch = some .ausgeschlossen ∧
    euVerbreitungPflicht107 fassung107 true true .veroeffentlichung = some .besteht ∧
    euVerbreitungPflicht107 fassung107 false true .brief = some .nichtGeregelt ∧
    euVerbreitungPflicht107 ⟨2018, 1, 2⟩ true false .brief = none ∧
    verbreitungErfuellt107 fassung107 .nein .nein true = some .ja ∧ verbreitungErfuellt107 fassung107 .ja .ja false = some .ja ∧
    verbreitungErfuellt107 fassung107 .ja .offen false = some .offen ∧ verbreitungErfuellt107 fassung107 .offen .nein false = some .nein ∧
    verbreitungErfuellt107 ⟨2018, 1, 2⟩ .ja .ja true = none ∧
    gesellschaftInKenntnisSetzen107 fassung107 false false = some .besteht ∧
    gesellschaftInKenntnisSetzen107 fassung107 true false = some .nichtGeregelt ∧
    gesellschaftInKenntnisSetzen107 fassung107 false true = some .nichtGeregelt ∧
    gesellschaftInKenntnisSetzen107 ⟨2018, 1, 2⟩ false false = none := by decide

/-- **Inhalt der Einberufung:** Eine nicht börsenotierte Gesellschaft ohne Besonderheiten braucht fünf Angaben; bei Börsenotierung kommen die Rechte,
    Wege für Vollmachten und die Zahlen hinzu; die Information über die Rechte entfällt, wenn sie mit Hinweis im Netz steht. -/
theorem angaben_beispiele106 :
    pflichtangaben106 ⟨false, false, false, false, false, false, false, false, false, false, false, false⟩
      = [.firmaTagBeginnzeitOrt, .tagesordnung, .einsichtsmoeglichkeiten, .teilnahmeAdresseFormZeitpunkt, .vertreterBestellungUndVerfahren] ∧
    pflichtangaben106 ⟨true, true, true, true, true, false, false, true, true, true, true, true⟩
      = [.firmaTagBeginnzeitOrt, .satellitenversammlung, .uebertragung, .tagesordnung, .gesonderteAbstimmung, .einsichtsmoeglichkeiten,
         .internetadresseDerUnterlagen, .rechteUndZeitpunkte, .weitergehendeRechteinformation, .nachweisErlaeutern, .nachweisstichtagMitHinweis,
         .teilnahmeAdresseFormZeitpunkt, .verfahrenElektronischUndBrief, .vertreterBestellungUndVerfahren, .formulare,
         .elektronischeWegeFuerVollmachten, .gesamtzahlAktienUndStimmrechte, .gesondertJeGattung] ∧
    (pflichtangaben106 ⟨true, false, false, false, false, true, false, false, false, false, false, false⟩).contains .weitergehendeRechteinformation = false ∧
    (pflichtangaben106 ⟨true, false, false, false, false, false, true, false, false, false, false, false⟩).contains .weitergehendeRechteinformation = false ∧
    (pflichtangaben106 ⟨true, false, false, false, false, false, false, false, false, false, false, false⟩).contains .weitergehendeRechteinformation = true ∧
    (pflichtangaben106 ⟨false, false, false, false, false, false, false, true, false, false, false, true⟩).contains .nachweisErlaeutern = false ∧
    (pflichtangaben106 ⟨false, false, false, false, false, false, false, true, false, false, false, true⟩).contains .gesondertJeGattung = false ∧
    fehlendeAngaben106 fassungHV2009 ⟨false, false, false, false, false, false, false, false, false, false, false, false⟩
      [.firmaTagBeginnzeitOrt, .tagesordnung, .einsichtsmoeglichkeiten, .teilnahmeAdresseFormZeitpunkt]
      = some [.vertreterBestellungUndVerfahren] ∧
    fehlendeAngaben106 ⟨2009, 7, 31⟩ ⟨false, false, false, false, false, false, false, false, false, false, false, false⟩ [] = none := by decide

/-- **Wer Vorschläge macht** (§ 108 Abs 1 und 2), ab Versammlungen am 1. Jänner 2027. -/
theorem vorschlaege_beispiele108 :
    vorschlagendeOrgane108 versammlungen2027 .anderer false false = some [.vorstand, .aufsichtsrat] ∧
    vorschlagendeOrgane108 versammlungen2027 .wahlAufsichtsrat false false = some [.aufsichtsrat] ∧
    vorschlagendeOrgane108 versammlungen2027 .verguetungspolitik false false = some [.aufsichtsrat] ∧
    vorschlagendeOrgane108 versammlungen2027 .abschlussOderSonderpruefer false false = some [.aufsichtsrat] ∧
    vorschlagendeOrgane108 versammlungen2027 .anderer true false = some [] ∧ vorschlagendeOrgane108 versammlungen2027 .anderer false true = some [] ∧
    vorschlagendeOrgane108 ⟨2026, 12, 31⟩ .anderer false false = none ∧
    zuWaehlen108 versammlungen2027 10 8 = some 2 ∧ zuWaehlen108 versammlungen2027 6 6 = some 0 ∧ zuWaehlen108 ⟨2026, 12, 31⟩ 10 8 = none ∧
    fehlendeWahlangaben108 versammlungen2027 true [.bisherigeZahl] = some [.zuWaehlendeZahl, .mindestsitzeUndWiderspruch, .erklaerungDerPerson] ∧
    fehlendeWahlangaben108 versammlungen2027 false [.bisherigeZahl, .zuWaehlendeZahl, .erklaerungDerPerson] = some [] ∧
    fehlendeWahlangaben108 ⟨2026, 12, 31⟩ true [] = none := by decide

/-- **Unterlagen, Netz und Abschrift** (§ 108 Abs 3 bis 5). -/
theorem unterlagen_beispiele108 :
    unterlagen108Abs3 true true = [.beschlussvorschlaege, .unterlagen96UndBericht, .vertragsentwurf, .sonstigeBerichte] ∧
    unterlagen108Abs3 false false = [.beschlussvorschlaege, .sonstigeBerichte] ∧
    internetUnterlagen108Abs4 fassung108 true false false = some [.einberufung, .beschlussvorschlaege, .sonstigeBerichte, .vollmachtsformulare,
      .verguetungspolitikUndBericht] ∧
    internetUnterlagen108Abs4 fassung108 false true true = some [] ∧ internetUnterlagen108Abs4 ⟨2026, 6, 29⟩ true true true = none ∧
    internetBis108 fassung108 ⟨2027, 1, 31⟩ = some ⟨2027, 2, 28⟩ ∧ internetBis108 ⟨2026, 6, 29⟩ ⟨2027, 1, 31⟩ = none ∧
    abschriftPflicht108 fassung108 false true false = some .besteht ∧ abschriftPflicht108 fassung108 false true true = some .ausgeschlossen ∧
    abschriftPflicht108 fassung108 true true false = some .nichtGeregelt ∧ abschriftPflicht108 fassung108 false false false = some .nichtGeregelt ∧
    abschriftPflicht108 ⟨2026, 6, 29⟩ false true false = none ∧
    uebersendungsEnde108 (argKalender .offen) fassung108 (Datum.toTag ⟨2027, 6, 24⟩) false true false = some (.bis (.am (Datum.toTag ⟨2027, 6, 3⟩))) ∧
    uebersendungsEnde108 (argKalender .offen) fassung108 (Datum.toTag ⟨2027, 6, 24⟩) false true true = some .entfaellt ∧
    uebersendungsEnde108 (argKalender .offen) fassung108 (Datum.toTag ⟨2027, 6, 24⟩) true true false = some .nichtGeregelt ∧
    uebersendungsEnde108 (argKalender .offen) fassung108 (Datum.toTag ⟨2027, 6, 24⟩) false false false = some .nichtGeregelt ∧
    uebersendungsEnde108 (argKalender .offen) ⟨2026, 6, 29⟩ 9000 false true false = none := by decide

/-- **Die Zeitplan-Tage stimmen mit den Einzelfunktionen überein** (dieselbe Frage, eine Antwort): Einberufungsende und Übersendung. -/
theorem zeitplan_einig_107 (k : Fristkalender) (tag : Datum) (hv : Nat) (o : Bool) (s : Option Nat) (h : Datum.lt tag fassung108 = false)
    (h7 : Datum.lt tag fassung107 = false) :
    (zeitplan k tag hv o s).map (fun p => p.einberufung) = einberufungsEnde107 k tag hv o s := by
  simp [zeitplan, einberufungsEnde107, seitTag, h, h7]

/-- **Erste Tage der Fassungen.** -/
theorem fassungen106 :
    (fehlendeAngaben106 ⟨2009, 8, 1⟩ ⟨false, false, false, false, false, false, false, false, false, false, false, false⟩ []).isSome = true ∧
    wegZulaessig107 ⟨2018, 1, 3⟩ .veroeffentlichung false false false = some .besteht ∧ zuWaehlen108 ⟨2027, 1, 1⟩ 3 1 = some 2 := by decide

/-- **Weitere Grenzen:** ein Werktag nach Freitag und nach Samstag ist der Montag; Werktag davor vom Sonntag der Freitag; alle Wahlangaben; Unterlagen der
    außerordentlichen Versammlung mit Vertrag. -/
theorem grenzen13 :
    werktagNach 1 (Datum.toTag ⟨2027, 6, 4⟩) = Datum.toTag ⟨2027, 6, 7⟩ ∧ werktagNach 1 (Datum.toTag ⟨2027, 6, 5⟩) = Datum.toTag ⟨2027, 6, 7⟩ ∧
    werktagNach 2 (Datum.toTag ⟨2027, 6, 3⟩) = Datum.toTag ⟨2027, 6, 7⟩ ∧ werktagVor 1 (Datum.toTag ⟨2027, 6, 6⟩) = Datum.toTag ⟨2027, 6, 4⟩ ∧
    fehlendeWahlangaben108 versammlungen2027 false [] = some [.bisherigeZahl, .zuWaehlendeZahl, .erklaerungDerPerson] ∧
    internetUnterlagen108Abs4 fassung108 true false true = some [.einberufung, .beschlussvorschlaege, .vertragsentwurf, .sonstigeBerichte,
      .vollmachtsformulare, .verguetungspolitikUndBericht] := by decide

/-- **Ein Werktagsbegriff:** `werktagAktG` ist für Tage ab dem 1. August 2011 dieselbe Regel wie § 13 Abs 6 in `FormKonzern.werktag13`. -/
theorem werktag_wie_13 :
    AktG.FormKonzern.werktag13 (argKalender .offen) ⟨2027, 6, 11⟩ = some (werktagAktG (Datum.toTag ⟨2027, 6, 11⟩)) ∧
    AktG.FormKonzern.werktag13 (argKalender .offen) ⟨2027, 3, 26⟩ = some (werktagAktG (Datum.toTag ⟨2027, 3, 26⟩)) ∧
    AktG.FormKonzern.werktag13 (argKalender .offen) ⟨2027, 6, 12⟩ = some (werktagAktG (Datum.toTag ⟨2027, 6, 12⟩)) := by decide

/-- **Erster Tag der Fassung von § 108:** 30. Juni 2026. -/
theorem erster_tag108 : abschriftPflicht108 ⟨2026, 6, 30⟩ false true false = some .besteht := by decide

end AustrianLawLean.AktG.EinberufungFristen
