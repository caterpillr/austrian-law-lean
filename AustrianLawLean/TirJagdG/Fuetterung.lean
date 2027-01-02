import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Tiroler Jagdgesetz 2004: Wildfütterung und Fütterungsanlagen (§§ 46, 46a)

Fassung: RIS, Landesrecht Tirol, geltende Fassung am 2. Jänner 2027, Gesetzesnummer 10000088. Dokumentnummern: § 46
`LTI40051042` (seit 20. August 2024), § 46a `LTI40050104` (seit 1. Jänner 2024).

Der Altbestand an Fütterungsanlagen steht in § 69 Abs 5 des Gesetzes; Rotwild in Tuberkulose-Seuchengebieten regelt die
Rotwild-Tbc-Bekämpfungsplan-Verordnung (Gesetzesnummer 20000476), § 6 (`LTI40035215`). Aus der Sechsten Durchführungsverordnung (Gesetzesnummer 20000621) sind
§ 10 (`LTI40038046`) und § 11 (`LTI40038047`) herangezogen.

Zitate (wörtlich, gekürzt mit „[…]“):
* **§ 46 Abs 1:** „Der Jagdausübungsberechtigte hat dem Rotwild und dem Muffelwild frühestens ab dem 16. November bis längstens
  15. Mai des folgenden Jahres und dem Rehwild frühestens ab dem 1. Oktober bis längstens 15. Mai des folgenden Jahres
  ausreichend Futtermittel vorzulegen, soweit es zur Sicherung eines angemessenen Wildbestandes oder zur Vermeidung von
  Schäl- und Verbissschäden erforderlich ist.“
* **§ 46 Abs 2:** „Die Fütterung von Stein- und Gamswild ist verboten.“
* **§ 46 Abs 8:** „Die Vorlage von Salz gilt nicht als Fütterung im Sinn der Abs. 1 bis 7; sie ist an Fütterungsanlagen während
  der Fütterungszeiten verboten.“
* **§ 46a Abs 2:** „[…] so hat die Bezirksverwaltungsbehörde die Ausführung des Vorhabens binnen zwei Monaten nach Vorliegen der
  vollständigen Anzeige mit schriftlichem Bescheid zu untersagen. […] diese Frist in angemessenem Ausmaß, höchstens jedoch bis
  zu sechs Monaten zu erstrecken. […] Im Hinblick auf die Errichtung, wesentliche Änderung, Verlegung oder den Betrieb von
  Fütterungsanlagen für Rotwild oder Muffelwild hat eine solche Untersagung auch dann zu erfolgen, wenn sich die
  Fütterungsanlage in einem Schutzwaldsanierungsgebiet oder in einer Entfernung von weniger als 300 m von Waldbeständen unter
  50 Jahren bzw. von landwirtschaftlichen Anbauflächen befindet, es sei denn der Bestand der Fütterungsanlage an diesem Standort
  wäre aus Gründen der Hintanhaltung von Wildschäden anderen Standorten vorzuziehen.“
* **§ 46a Abs 5:** „Wird innerhalb von zwei Monaten bzw. der nach Abs. 2 erstreckten Frist die Ausführung des angezeigten
  Vorhabens nicht untersagt oder stimmt die Bezirksverwaltungsbehörde diesem ausdrücklich zu, so darf es, allenfalls unter
  Einhaltung der nach Abs. 3 vorgeschriebenen Auflagen, ausgeführt werden.“
* **§ 46a Abs 9:** „[…] diese samt allen ihr dienenden Einrichtungen innerhalb von sechs Monaten ab dem Zeitpunkt, in dem das
  Vorhaben nach Abs. 5 erster Satz ausgeführt werden darf, vollständig zu entfernen.“
* **Rotwild-Tbc-Bekämpfungsplan-Verordnung § 6 Abs 4 und 5:** „Der Betrieb von Rotwildfütterungen in den Jagdgebieten der
  Bekämpfungszone ist verboten, sofern der Amtstierarzt nichts anderes bestimmt.“ und „Die Winterfütterung von Rotwild in den
  Jagdgebieten der Überwachungszone darf nur auf Anordnung des Amtstierarztes erfolgen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Die Funktionen mit einem Tag und `Option`-Ergebnis geben `none` vor dem 20. August 2024 (§ 46) bzw. dem 1. Jänner 2024 (§ 46a). Die frühere Fassung des § 46 vom
1. Jänner 2020 (`LTI40043387`) regelte Kundmachung und Inkrafttreten der Verordnung nach Abs 4 selbst und hatte keine
Abs 9 und 10; die des § 46a vom 1. April 2022
(`LTI40047315`) ließ die Unterlagen ‚aushändigen‘ statt ‚übermitteln‘. Für Anlagen, die beim Inkrafttreten der Novelle LGBl. Nr.
64/2015 bestanden, gilt § 69 Abs 5 (`altbestandAngezeigt`).

## Rechtsprechung

* VwGH Ra 2019/03/0123 vom 9. Dezember 2019 (`ECLI:AT:VWGH:2019:RA2019030123.L06`): Schneefälle ab Mitte November sind
  nach dem Rechtssatz zu § 46 Abs 1 und 4 »jedenfalls nicht als außergewöhnliche Ereignisse« anzusehen
  (`schneefall_im_winter_gewoehnlich`).
* VwGH Ra 2019/03/0123 (`ECLI:AT:VWGH:2019:RA2019030123.L05`): Die Pflicht nach § 46 Abs 1 besteht nur, soweit die
  Fütterung erforderlich ist (Eingabe `erforderlich`).
* VwGH Ra 2022/03/0018 vom 23. Juni 2022 (`ECLI:AT:VWGH:2022:RA2022030018.L01`, `…L02`): Die Einzäunung nach § 46a Abs 7
  trifft den Jagdausübungsberechtigten und ist so lange aufrecht zu halten, als die Anlage betrieben wird.
* VwGH Ra 2021/03/0146 vom 19. Dezember 2022 (`ECLI:AT:VWGH:2022:RA2021030146.L08`): Ob eine Einzäunung ‚rotwildsicher‘ ist,
  ist ohne nähere Vorschriften im Einzelfall zu ermitteln.
  Für die Einzäunung der Rehwildfütterung nennt § 10 der Sechsten Durchführungsverordnung (`LTI40038046`) Höchstweiten der
  Lattung (18 cm senkrecht, 27 cm waagrecht).

## Befunde

* **Das Fütterungsverbot für Stein- und Gamswild kennt keine Zeit und keine Verordnung (`steinwild_nie`).**
* **Rehwild darf früher gefüttert werden als Rotwild (`reh_ab_oktober`):** ab 1. Oktober, Rot- und Muffelwild erst ab 16. November,
  alle längstens bis 15. Mai.
* **Für Rotwild in der Tuberkulose-Zone geht die Verordnung vor (`tbc_bekaempfung_verboten`).**
* **Die Untersagungsfrist kann auf höchstens sechs Monate erstreckt werden; ob diese zusätzlich zu den zwei Monaten zählen,
  sagt der Text nicht (`erstreckung_zwischen_sechs_und_acht_offen`).**
* **Eine Untersagung nach Ablauf der Frist macht das Vorhaben nicht eindeutig unzulässig (`spaete_untersagung_offen`):** Abs 5
  lässt die Ausführung zu; ob ein verspäteter, aber nicht bekämpfter Bescheid bindet, ist offen.

## Nicht modelliert

* Die Verordnungen nach § 46 Abs 4 und 5 (ihr Vorhandensein ist Eingabe), die Genehmigung für Muffelwild (Abs 9), die
  Wildbestanderhebung (Abs 10), die Kontrollaufträge (Abs 6).
* § 46 Abs 1 zweiter Satz (nur an Fütterungsanlagen und mit den Futtermitteln der Verordnung).
* Die Sechste Durchführungsverordnung (Gesetzesnummer 20000621) außer §§ 10 (Höchstweiten der Einzäunung, als Zitat) und 11: Wildbestandserhebung, Futtermittel (§§ 5 bis 7,
  die Verordnung nach § 46 Abs 7), Bauart, Einzäunungsmaße und Hygiene der Anlagen (§§ 8 bis 12).
* § 6 Abs 2 der Rotwild-Tbc-Bekämpfungsplan-Verordnung (keine Salzlecken auf Weidegebieten von Nutztieren) und die
  Rotwild-Tbc-Verordnung des Bundes, auf deren § 3 Abs 1 sie sich stützt.
* § 46a Abs 3 (Auflagen), Abs 4 (Zustellung), Abs 11 (Zuwarten), Abs 12 (Grundeigentümer), Abs 13 (Verordnung über Bauart und
  Einreichunterlagen). Für die Verlegung und Auflassung von Rot- und Muffelwildfütterungen (Abs 2 letzter Satz) ist die
  Wertung Eingabe.
* Strafbarkeit (§ 70 Abs 1 Z 22, Abs 2 Z 23 bis 25), § 40 Abs 1 (Abschussverbot an Fütterungsanlagen, `TirJagdG.Verbote`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 46, 46a Tiroler Jagdgesetz 2004, Rotwild-Tbc-Verordnung § 6: Fütterungszeiten (Reh ab 1. Oktober, Rot- und Muffelwild ab 16. November, bis 15. Mai), Verbot für Stein- und Gamswild, Salz, Anzeige der Fütterungsanlage, Untersagung in zwei bis sechs Monaten, 300 m Abstand, Entfernung in sechs Monaten, Einzäunung | `steinwild_nie`, `reh_ab_oktober`, `tbc_bekaempfung_verboten`, `tirjagdg_abstand_grenze`, `ausfuehrung_grenze`

namespace AustrianLawLean.TirJagdG.Fuetterung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende

/-- Beginn der Fassung des § 46.

    @nicht-modelliert 10000088/p46/abs6: Kontrollauftrag an den Hegemeister mit Berichtsfrist von einem Monat, in diesem Paket nicht modelliert.
    @nicht-modelliert 10000088/p46/abs7: Auftrag an die Landesregierung zur Futtermittelverordnung; die Verordnung ist nicht modelliert.
    @nicht-modelliert 10000088/p46/abs9: Genehmigung weiterer Futtermittel für Muffelwild, in diesem Paket nicht modelliert.
    @nicht-modelliert 10000088/p46/abs10: Ausnahme von den Futtermittelbeschränkungen der nicht modellierten Verordnung bei Wildbestanderhebungen. -/
def giltAb46 : Datum := ⟨2024, 8, 20⟩

/-- Beginn der Fassung des § 46a.

    @nicht-modelliert 10000088/p46a/abs1/satz1: Anzeigepflicht mit Unterlagen nach der nicht modellierten Verordnung; die Nachfrist (Satz 2 und 3) ist modelliert.
    @nicht-modelliert 10000088/p46a/abs2/satz5: Untersagung der Auflassung oder Verlegung; die Erforderlichkeit ist eine Wertung, in diesem Paket nicht modelliert.
    @nicht-modelliert 10000088/p46a/abs3: Auflagenbescheid binnen zwei Monaten oder der erstreckten Frist, in diesem Paket nicht modelliert.
    @nicht-modelliert 10000088/p46a/abs4: Hinterlegung nach § 23 Zustellgesetz ohne Zustellversuch, in diesem Paket nicht modelliert.
    @nicht-modelliert 10000088/p46a/abs11: Zuwarten oder Aussetzen des Auftragsverfahrens bei nachträglicher Anzeige (Ermessen), nicht modelliert.
    @nicht-modelliert 10000088/p46a/abs12: Ersatzweise Vorschreibung an den Grundeigentümer, in diesem Paket nicht modelliert.
    @nicht-modelliert 10000088/p46a/abs13: Auftrag an die Landesregierung zur Verordnung über Fütterungsanlagen; die Verordnung ist nur zum Teil herangezogen. -/
def giltAb46a : Datum := ⟨2024, 1, 1⟩

/-- Wildarten, für die die §§ 46 und 46a eine Regel haben. -/
inductive Wild where
  /-- Rotwild. -/
  | rotwild
  /-- Muffelwild. -/
  | muffelwild
  /-- Rehwild. -/
  | rehwild
  /-- Steinwild. -/
  | steinwild
  /-- Gamswild. -/
  | gamswild
  deriving DecidableEq, Repr

/-- Liegt der Tag in der Fütterungszeit des § 46 Abs 1? Für Stein- und Gamswild gibt es keine. -/
def inFuetterungszeit (w : Wild) (d : Datum) : Bool :=
  let bisMai := d.monat < 5 || (d.monat == 5 && d.tag ≤ 15)
  match w with
  | .rotwild | .muffelwild => bisMai || d.monat == 12 || (d.monat == 11 && 16 ≤ d.tag)
  | .rehwild => bisMai || 10 ≤ d.monat
  | .steinwild | .gamswild => false

/-- Lage des Jagdgebiets nach der Rotwild-Tbc-Verordnung. -/
inductive Zone where
  /-- Außerhalb beider Zonen. -/
  | keine
  /-- Bekämpfungszone; `abweichend`: der Amtstierarzt hat anderes bestimmt. -/
  | bekaempfung (abweichend : Bool)
  /-- Überwachungszone; `angeordnet`: die Fütterung ist vom Amtstierarzt angeordnet. -/
  | ueberwachung (angeordnet : Bool)
  deriving DecidableEq, Repr

/-- Die Lage an einem Tag. Alle Felder sind Pflicht. -/
structure Lage where
  /-- Wildart. -/
  wild : Wild
  /-- Tag der Fütterung. -/
  tag : Datum
  /-- „soweit es […] erforderlich ist“. -/
  erforderlich : Wertung
  /-- Für das Gebiet schreibt eine Verordnung nach Abs 4 die Fütterung vor. -/
  vorgeschrieben : Bool
  /-- Für das Gebiet untersagt eine Verordnung nach Abs 5 die Fütterung an diesem Tag. -/
  untersagt : Bool
  /-- Tbc-Zone. -/
  zone : Zone

/-- Antwort zur Fütterung. -/
inductive Futter where
  /-- Fütterung verboten. -/
  | verboten
  /-- Pflicht zur Vorlage von Futtermitteln. -/
  | pflicht
  /-- Außerhalb der Fütterungszeit: nach Abs 1 nicht vorgesehen (**Lesart** der Grenzen „frühestens“ und „längstens“). -/
  | ausserhalbDerZeit
  /-- In der Zeit, aber nicht erforderlich: keine Pflicht. -/
  | keinePflicht
  /-- Ob eine Pflicht besteht, ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- Verbietet die Tbc-Verordnung die Rotwildfütterung in dieser Zone? -/
def tbcVerbot : Zone → Bool
  | .keine => false
  | .bekaempfung abweichend => !abweichend
  | .ueberwachung angeordnet => !angeordnet

/-- @key 10000088/p46/abs1
    @key 10000088/p46/abs2
    @key 10000088/p46/abs4
    @key 10000088/p46/abs5 Was gilt für die Fütterung an diesem Tag? Zuerst die Verbote (Stein- und Gamswild, Tbc-Zone für
    Rotwild, Verordnung nach Abs 5), bei einer Untersagung nach Abs 5 neben einer Vorschreibung nach Abs 4 `offen` (Lesart: der Text regelt den
    Widerstreit nicht), dann eine Vorschreibung nach Abs 4 (auch außerhalb der Zeit), dann die Zeit und die
    Erforderlichkeit. `none` vor dem 20. August 2024. -/
def fuetterung (l : Lage) : Option Futter :=
  if Datum.lt l.tag giltAb46 then none
  else some <|
    if l.wild = .steinwild ∨ l.wild = .gamswild then .verboten
    else if l.wild = .rotwild ∧ tbcVerbot l.zone = true then .verboten
    else if l.untersagt then (if l.vorgeschrieben then .offen else .verboten)
    else if l.vorgeschrieben then .pflicht
    else if !inFuetterungszeit l.wild l.tag then .ausserhalbDerZeit
    else match l.erforderlich with
      | .ja => .pflicht
      | .nein => .keinePflicht
      | .offen => .offen

/-- @key 10000088/p46/abs8 Ist die Salzvorlage verboten? An Fütterungsanlagen während der Fütterungszeit der Wildart. Ob
    auch die durch Verordnung nach Abs 4 vorgeschriebene Zeit eine Fütterungszeit ist (`vorgeschrieben`), ist `offen`.
    `none` vor dem 20. August 2024. -/
def salzVerboten (anFuetterungsanlage vorgeschrieben : Bool) (w : Wild) (d : Datum) : Option Wertung :=
  if Datum.lt d giltAb46 then none
  else some <|
    if !anFuetterungsanlage then .nein
    else if inFuetterungszeit w d then .ja
    else if vorgeschrieben then .offen
    else .nein

/-- @key 10000088/p46/abs3 Hat die Behörde die Fütterung mit Bescheid vorzuschreiben, weil die Pflicht nach Abs 1 nicht in
    ausreichendem Maß erfüllt wird? -/
def vorschreibungPflicht (pflicht ausreichendErfuellt : Wertung) : Wertung := pflicht.und ausreichendErfuellt.nicht

/-- Ist ein Schneefall an diesem Tag ein ‚außergewöhnliches Ereignis‘ im Sinn des § 46 Abs 4? Im Zeitraum der
    Rotwildfütterung ab 16. November nein (VwGH Ra 2019/03/0123), sonst eine Frage des Einzelfalls. `none` vor dem
    20. August 2024. -/
def schneefallAussergewoehnlich (d : Datum) : Option Wertung :=
  if Datum.lt d giltAb46 then none else some (if inFuetterungszeit .rotwild d then .nein else .offen)

/-! ## Anzeige und Untersagung (§ 46a) -/

/-- @key 10000088/p46a/abs1/satz2
    @key 10000088/p46a/abs1/satz3 Darf die Behörde diese Nachfrist in Tagen setzen? Höchstens zwei Wochen. -/
def nachfristZulaessig (tage : Nat) : Bool := tage ≤ 14

/-- @key 10000088/p46a/abs2/satz3 Ist eine Untersagungsfrist von `monate` zulässig? Zwei Monate regulär, erstreckt
    höchstens sechs; ob die sechs Monate die ersten zwei einschließen, sagt der Text nicht (bis 8 `offen`). -/
def fristZulaessig (monate : Nat) : Wertung :=
  if monate < 2 then .nein else if monate ≤ 6 then .ja else if monate ≤ 8 then .offen else .nein

/-- Reaktion der Behörde. -/
structure Behoerde where
  /-- Sie hat ausdrücklich zugestimmt. -/
  zugestimmt : Bool
  /-- Tag der rechtswirksamen Zustellung eines Untersagungsbescheids (§ 46a Abs 4). -/
  untersagtAm : Option Datum

/-- Wie `darfAusfuehren`, für eine Frist von `monate` ohne Prüfung ihrer Zulässigkeit. -/
def ausfuehrbar (vollstaendig heute : Datum) (monate : Nat) (b : Behoerde) : Wertung :=
  let ende := vollstaendig.plusMonate monate
  match b.untersagtAm with
  | some t =>
    match rechtzeitigMitOderOhneVerschiebung ende t with
    | .ja => .nein
    | _ => .offen
  | none => if b.zugestimmt then .ja else (rechtzeitigMitOderOhneVerschiebung ende heute).nicht

/-- @key 10000088/p46a/abs5
    @key 10000088/p46a/abs2/satz2 Darf das angezeigte Vorhaben am Tag `heute` ausgeführt werden? `vollstaendig`: Vorliegen
    der vollständigen Anzeige; `monate`: die gesetzte Frist (2, oder erstreckt bis 6). Eine Untersagung in der Frist
    schließt aus, eine erst danach zugestellte führt zu `offen`. Bei 7 oder 8 Monaten (`fristZulaessig` ist dort `offen`)
    gilt die Antwort nur, wenn sie mit sechs Monaten dieselbe ist. `none` vor dem 1. Jänner 2024 und bei einer Frist unter
    zwei oder über acht Monaten. -/
def darfAusfuehren (vollstaendig heute : Datum) (monate : Nat) (b : Behoerde) : Option Wertung :=
  if Datum.lt vollstaendig giltAb46a || monate < 2 || 8 < monate then none
  else
    let x := ausfuehrbar vollstaendig heute monate b
    some <| if monate ≤ 6 || x == ausfuehrbar vollstaendig heute 6 b then x else .offen

/-- Angaben zum Standort einer Fütterungsanlage. Entfernungen in Metern. -/
structure Standort where
  /-- Wild, für das die Anlage bestimmt ist. -/
  wild : Wild
  /-- In einem Schutzwaldsanierungsgebiet. -/
  schutzwaldsanierung : Bool
  /-- Abstand zum nächsten Waldbestand unter 50 Jahren. -/
  jungwald : Nat
  /-- Abstand zur nächsten landwirtschaftlichen Anbaufläche. -/
  anbauflaeche : Nat
  /-- Der Standort ist zur Hintanhaltung von Wildschäden anderen vorzuziehen. -/
  vorzuziehen : Wertung
  /-- Das Vorhaben widerspricht dem Gesetz oder der Verordnung nach Abs 13 in Ausführung oder Lage. -/
  widerspricht : Wertung

/-- @key 10000088/p46a/abs2/satz1
    @key 10000088/p46a/abs2/satz4 Muss die Behörde Errichtung, Änderung, Verlegung oder Betrieb untersagen? Bei
    Widerspruch zu den Vorschriften; bei Rot- und Muffelwild auch im Schutzwaldsanierungsgebiet oder unter 300 m von
    Jungwald oder Anbauflächen, außer der Standort ist vorzuziehen. -/
def untersagungZwingend (s : Standort) : Wertung :=
  let lage := ofBool ((decide (s.wild = .rotwild) || decide (s.wild = .muffelwild)) &&
    (s.schutzwaldsanierung || s.jungwald < 300 || s.anbauflaeche < 300))
  s.widerspricht.oder (lage.und s.vorzuziehen.nicht)

/-- @key 10000088/p46a/abs9 Wurde die Anlage bei Verlegung oder Auflassung am Tag `entfernt` noch rechtzeitig vollständig
    entfernt? `ab`: Tag, an dem das Vorhaben ausgeführt werden durfte. `none` vor dem 1. Jänner 2024. -/
def entfernungRechtzeitig (ab entfernt : Datum) : Option Wertung :=
  if Datum.lt ab giltAb46a then none
  else some <| rechtzeitigAvgOderArt5 (ab.plusMonate 6) entfernt

/-- Wie ist der Wildbestand an der Anlage zu zählen? -/
inductive Zaehlung where
  /-- Zähleinrichtung in geschlossener Bauweise. -/
  | einrichtung
  /-- Wildkameras. -/
  | wildkamera
  /-- Keine Zählvorkehrung vorgesehen. -/
  | nichtVerlangt
  deriving DecidableEq, Repr

/-- @key 10000088/p46a/abs6 Zählvorkehrung an der Anlage. Das Gesetz nennt Zähleinrichtungen für Rotwild; § 11 der Sechsten
    Durchführungsverordnung verlangt sie auch für Muffelwild und sieht Wildkameras vor, wenn keine Einrichtung möglich oder
    sinnvoll ist (`moeglich` falsch). -/
def zaehlung (w : Wild) (moeglich : Bool) : Zaehlung :=
  match w with
  | .rotwild | .muffelwild => if moeglich then .einrichtung else .wildkamera
  | _ => .nichtVerlangt

/-- @key 10000088/p46a/abs7 Muss eine Rehwildfütterung eingezäunt sein? Wenn im Gebiet mehrere Schalenwildarten, auch als
    Wechselwild, vorkommen (`mehrereArten`) und keine Ausnahme bewilligt ist. Die Ausnahme setzt voraus, dass im näheren
    Einzugsbereich nur Rehwild vorkommt; sie ist zu widerrufen, wenn sich das ändert. -/
def einzaeunungPflicht (w : Wild) (mehrereArten ausnahmeBewilligt : Bool) : Bool :=
  decide (w = .rehwild) && mehrereArten && !ausnahmeBewilligt

/-- @key 10000088/p46a/abs8 Hat die Behörde bei geänderten Verhältnissen Auflagen oder Änderungen vorzuschreiben? Nur wenn
    die maßgeblichen Verhältnisse sich geändert haben und sie
    erforderlich sind, und nicht, wenn der Aufwand außer Verhältnis steht (lit a) oder nur geringfügige Beeinträchtigungen der
    Waldkulturen bestehen, die die Wiederbewaldung nicht gefährden (lit b). -/
def auflagenNachtraeglich (geaendert erforderlich unverhaeltnismaessig geringfuegig : Wertung) : Wertung :=
  geaendert.und <| erforderlich.und (unverhaeltnismaessig.nicht.und geringfuegig.nicht)

/-- Mangel bei einer Fütterungsanlage. -/
inductive Mangel where
  /-- Ohne Anzeige errichtet oder verlegt. -/
  | ohneAnzeige
  /-- Ohne Anzeige wesentlich geändert, oder ohne vorgeschriebene Einzäunung, oder wesentlich abweichend ausgeführt. -/
  | abweichend
  deriving DecidableEq, Repr

/-- Auftrag der Behörde nach Abs 10. -/
inductive Auftrag where
  /-- Beseitigung und erforderlichenfalls Wiederherstellung. -/
  | beseitigung
  /-- Herstellung des gesetzmäßigen Zustands. -/
  | herstellung
  deriving DecidableEq, Repr

/-- @key 10000088/p46a/abs10 Welcher Auftrag folgt? Ohne Anzeige errichtet oder verlegt: Beseitigung. Sonst Herstellung, und
    ist die technisch nicht möglich oder wirtschaftlich nicht vertretbar (`herstellbar` falsch), Beseitigung. -/
def auftrag (m : Mangel) (herstellbar : Bool) : Auftrag :=
  match m with
  | .ohneAnzeige => .beseitigung
  | .abweichend => if herstellbar then .herstellung else .beseitigung

/-- Gilt eine beim Inkrafttreten der Novelle LGBl. Nr. 64/2015 bestehende Anlage als angezeigt und nicht untersagt
    (§ 69 Abs 5)? Wenn sie damals in JAFAT eingetragen war oder bis 30. September 2016 angezeigt wurde. -/
def altbestandAngezeigt (jafat : Bool) (angezeigt : Option Datum) : Bool :=
  jafat || angezeigt.any (fun t => Datum.le t ⟨2016, 9, 30⟩)

/-! ## Sätze -/

/-- **Stein- und Gamswild nie**, gleich was Verordnung oder Erforderlichkeit sagen. -/
theorem steinwild_nie (l : Lage) (h : l.wild = .steinwild ∨ l.wild = .gamswild) (ht : Datum.lt l.tag giltAb46 = false) :
    fuetterung l = some .verboten := by
  unfold fuetterung
  simp only [ht, Bool.false_eq_true, ite_false]
  rw [ite_eq_left h]

/-- **Rechtsprechungssatz** (VwGH Ra 2019/03/0123, `ECLI:AT:VWGH:2019:RA2019030123.L06`): Ein Schneefall am 20. November
    ist nicht außergewöhnlich, einer am 20. Oktober kann es sein. -/
theorem schneefall_im_winter_gewoehnlich :
    schneefallAussergewoehnlich ⟨2026, 11, 20⟩ = some .nein ∧
      schneefallAussergewoehnlich ⟨2026, 10, 20⟩ = some .offen := by
  decide

/-- Musterfall für die Beispiele: Rehwild im Dezember 2026, Fütterung erforderlich, keine Verordnung. -/
def musterLage : Lage := ⟨.rehwild, ⟨2026, 12, 1⟩, .ja, false, false, .keine⟩

example : fuetterung { musterLage with wild := .gamswild, vorgeschrieben := true } = some .verboten :=
  steinwild_nie _ (Or.inr rfl) (by decide)

/-- **Rehwild ab 1. Oktober**, Rot- und Muffelwild ab 16. November, alle bis 15. Mai. -/
theorem reh_ab_oktober :
    inFuetterungszeit .rehwild ⟨2026, 10, 1⟩ = true ∧ inFuetterungszeit .rehwild ⟨2026, 9, 30⟩ = false ∧
      inFuetterungszeit .rotwild ⟨2026, 11, 16⟩ = true ∧ inFuetterungszeit .rotwild ⟨2026, 11, 15⟩ = false ∧
      inFuetterungszeit .muffelwild ⟨2026, 12, 31⟩ = true ∧ inFuetterungszeit .muffelwild ⟨2027, 5, 15⟩ = true ∧
      inFuetterungszeit .muffelwild ⟨2027, 5, 16⟩ = false ∧ inFuetterungszeit .rehwild ⟨2027, 5, 16⟩ = false ∧
      inFuetterungszeit .rotwild ⟨2027, 1, 1⟩ = true ∧ inFuetterungszeit .gamswild ⟨2027, 1, 1⟩ = false := by
  decide

/-- **Fälle der Antwort.** -/
theorem fuetterung_beispiele :
    fuetterung musterLage = some .pflicht ∧
      fuetterung { musterLage with erforderlich := .nein } = some .keinePflicht ∧
      fuetterung { musterLage with erforderlich := .offen } = some .offen ∧
      fuetterung { musterLage with tag := ⟨2026, 9, 30⟩ } = some .ausserhalbDerZeit ∧
      fuetterung { musterLage with tag := ⟨2026, 9, 30⟩, vorgeschrieben := true } = some .pflicht ∧
      fuetterung { musterLage with untersagt := true } = some .verboten ∧
      fuetterung { musterLage with untersagt := true, vorgeschrieben := true } = some .offen ∧
      fuetterung { musterLage with tag := ⟨2024, 8, 19⟩ } = none := by
  decide

/-- **Bekämpfungszone:** Rotwild nicht füttern, auch bei Pflicht; Rehwild bleibt unberührt. -/
theorem tbc_bekaempfung_verboten :
    fuetterung { musterLage with wild := .rotwild, zone := .bekaempfung false } = some .verboten ∧
      fuetterung { musterLage with wild := .rotwild, zone := .bekaempfung true } = some .pflicht ∧
      fuetterung { musterLage with wild := .rotwild, zone := .ueberwachung false } = some .verboten ∧
      fuetterung { musterLage with wild := .rotwild, zone := .ueberwachung true } = some .pflicht ∧
      fuetterung { musterLage with zone := .bekaempfung false } = some .pflicht := by
  decide

example : salzVerboten true false .rehwild ⟨2026, 12, 1⟩ = some .ja ∧
    salzVerboten false false .rehwild ⟨2026, 12, 1⟩ = some .nein ∧
    salzVerboten true false .rehwild ⟨2026, 9, 1⟩ = some .nein ∧
    salzVerboten true true .rehwild ⟨2026, 9, 1⟩ = some .offen ∧
    salzVerboten true false .rehwild ⟨2024, 8, 19⟩ = none := by decide

example : vorschreibungPflicht .ja .nein = .ja ∧ vorschreibungPflicht .ja .ja = .nein ∧
    vorschreibungPflicht .nein .nein = .nein := by decide

example : nachfristZulaessig 14 = true ∧ nachfristZulaessig 15 = false := by decide

/-- **Sechs oder acht Monate:** dazwischen sagt der Text nicht, ob die ersten zwei mitzählen. -/
theorem erstreckung_zwischen_sechs_und_acht_offen :
    fristZulaessig 1 = .nein ∧ fristZulaessig 2 = .ja ∧ fristZulaessig 6 = .ja ∧ fristZulaessig 7 = .offen ∧
      fristZulaessig 8 = .offen ∧ fristZulaessig 9 = .nein := by
  decide

/-- Musterfall: keine Reaktion der Behörde. -/
def musterStill : Behoerde := ⟨false, none⟩

/-- **Nach zwei Monaten ohne Untersagung darf gebaut werden.** Vollständige Anzeige am Montag, dem 4. Jänner 2027: Am
    4. März noch nicht, am 5. März ja; mit Erstreckung auf sechs Monate erst nach dem 4. Juli (ein Sonntag) bzw. 5. Juli. -/
theorem ausfuehrung_grenze :
    darfAusfuehren ⟨2027, 1, 4⟩ ⟨2027, 3, 4⟩ 2 musterStill = some .nein ∧
      darfAusfuehren ⟨2027, 1, 4⟩ ⟨2027, 3, 5⟩ 2 musterStill = some .ja ∧
      darfAusfuehren ⟨2027, 1, 4⟩ ⟨2027, 3, 5⟩ 6 musterStill = some .nein ∧
      darfAusfuehren ⟨2027, 1, 4⟩ ⟨2027, 7, 5⟩ 6 musterStill = some .offen ∧
      darfAusfuehren ⟨2027, 1, 4⟩ ⟨2027, 7, 6⟩ 6 musterStill = some .ja ∧
      darfAusfuehren ⟨2027, 1, 4⟩ ⟨2027, 1, 5⟩ 2 ⟨true, none⟩ = some .ja ∧
      darfAusfuehren ⟨2027, 1, 4⟩ ⟨2027, 7, 6⟩ 2 ⟨false, some ⟨2027, 3, 4⟩⟩ = some .nein ∧
      darfAusfuehren ⟨2023, 12, 31⟩ ⟨2027, 7, 6⟩ 2 musterStill = none ∧
      darfAusfuehren ⟨2027, 1, 4⟩ ⟨2027, 7, 20⟩ 7 musterStill = some .offen ∧
      darfAusfuehren ⟨2027, 1, 4⟩ ⟨2027, 3, 5⟩ 7 musterStill = some .nein ∧
      darfAusfuehren ⟨2027, 1, 4⟩ ⟨2027, 9, 20⟩ 7 musterStill = some .ja ∧
      darfAusfuehren ⟨2027, 1, 4⟩ ⟨2027, 9, 20⟩ 9 musterStill = none := by
  decide +kernel

/-- **Eine verspätete Untersagung** lässt die Antwort offen. -/
theorem spaete_untersagung_offen :
    darfAusfuehren ⟨2027, 1, 4⟩ ⟨2027, 7, 6⟩ 2 ⟨false, some ⟨2027, 4, 1⟩⟩ = some .offen := by
  decide +kernel

/-- Musterfall: Rotwildfütterung abseits von Jungwald und Anbauflächen. -/
def musterStandort : Standort := ⟨.rotwild, false, 300, 300, .nein, .nein⟩

/-- **Weniger als 300 Meter:** 299 m genügen zur Untersagung, 300 m nicht; für Rehwild gilt die Regel nicht. -/
theorem tirjagdg_abstand_grenze :
    untersagungZwingend musterStandort = .nein ∧
      untersagungZwingend { musterStandort with jungwald := 299 } = .ja ∧
      untersagungZwingend { musterStandort with anbauflaeche := 299 } = .ja ∧
      untersagungZwingend { musterStandort with schutzwaldsanierung := true } = .ja ∧
      untersagungZwingend { musterStandort with jungwald := 299, vorzuziehen := .ja } = .nein ∧
      untersagungZwingend { musterStandort with jungwald := 299, vorzuziehen := .offen } = .offen ∧
      untersagungZwingend { musterStandort with wild := .rehwild, jungwald := 0 } = .nein ∧
      untersagungZwingend { musterStandort with wild := .muffelwild, jungwald := 0 } = .ja ∧
      untersagungZwingend { musterStandort with widerspricht := .ja } = .ja := by
  decide

/-- **Sechs Monate zum Entfernen:** ab Montag, dem 4. Jänner 2027, endet die Frist am Sonntag, dem 4. Juli; der Montag ist
    noch rechtzeitig, der Dienstag nicht. -/
theorem entfernung_grenze :
    entfernungRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 7, 5⟩ = some .ja ∧
      entfernungRechtzeitig ⟨2027, 1, 4⟩ ⟨2027, 7, 6⟩ = some .nein ∧
      entfernungRechtzeitig ⟨2023, 12, 31⟩ ⟨2024, 1, 1⟩ = none := by
  decide +kernel

example : zaehlung .rotwild true = .einrichtung ∧ zaehlung .muffelwild true = .einrichtung ∧
    zaehlung .muffelwild false = .wildkamera ∧ zaehlung .rehwild true = .nichtVerlangt := by decide

example : einzaeunungPflicht .rehwild true false = true ∧ einzaeunungPflicht .rehwild true true = false ∧
    einzaeunungPflicht .rehwild false false = false ∧ einzaeunungPflicht .rotwild true false = false := by decide

example : auflagenNachtraeglich .ja .ja .nein .nein = .ja ∧ auflagenNachtraeglich .ja .ja .ja .nein = .nein ∧
    auflagenNachtraeglich .ja .ja .nein .ja = .nein ∧ auflagenNachtraeglich .ja .nein .nein .nein = .nein := by decide

example : auftrag .ohneAnzeige true = .beseitigung ∧ auftrag .abweichend true = .herstellung ∧
    auftrag .abweichend false = .beseitigung := by decide

/-- **Altbestand:** in JAFAT eingetragen oder bis 30. September 2016 angezeigt. -/
theorem tirjagdg_altbestand_grenze :
    altbestandAngezeigt true none = true ∧ altbestandAngezeigt false (some ⟨2016, 9, 30⟩) = true ∧
      altbestandAngezeigt false (some ⟨2016, 10, 1⟩) = false ∧ altbestandAngezeigt false none = false := by
  decide

end AustrianLawLean.TirJagdG.Fuetterung
