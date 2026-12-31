import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.GemVBG.Frist

/-!
# Gemeinde-Vertragsbedienstetengesetz Steiermark (GVBG 1962): Ansprüche bei Dienstverhinderung (§ 24)

Keine Rechtsauskunft. Siehe README.

Quelle: RIS, Steiermärkisches Gemeinde-Vertragsbedienstetengesetz (GVBG, Gesetzesnummer 20001642), Gesamtfassung vom
25. Dezember 2026. **§ 24 GVBG (LST40027510, in Kraft seit 14. Oktober 2020):**

Abs 1: „Ist der Vertragsbedienstete nach Antritt des Dienstes durch Unfall oder nach mindestens 14tägiger Dienstdauer durch
Krankheit an der Dienstleistung verhindert, ohne daß er die Verhinderung vorsätzlich oder durch grobe Fahrlässigkeit
herbeigeführt hat, so behält er den Anspruch auf das Monatsentgelt und die Kinderzulage bis zur Dauer von 6 Wochen, wenn aber
das Dienstverhältnis mindestens 5 Jahre gedauert hat, bis zur Dauer von 3 Monaten und wenn es mindestens 10 Jahre gedauert
hat, bis zur Dauer von 6 Monaten.“ Zur Verlängerung: „um die Hälfte, wenn die Krankheit die Folge einer Kriegsbeschädigung“
(oder einer gleichgehaltenen Schädigung) ist, für die eine Rente (Minderung der Erwerbsfähigkeit mindestens 50 v. H.) oder ein
Versehrtengeld (Versehrtheit mindestens 60 v. H.) bezogen wird, und „auf das Doppelte“ bei mindestens 70 v. H.

Abs 2: „Dauert die Dienstverhinderung über die im Abs. 1 bestimmten Zeiträume hinaus an, so erhält der Vertragsbedienstete für
die gleichen Zeiträume einen Zuschuss in der Höhe von 49 v. H. des ihm bei Eintritt der Dienstverhinderung gebührenden
Monatsentgeltes und der Kinderzulage.“

Abs 4: „Tritt innerhalb von 6 Monaten nach Wiederantritt des Dienstes abermals eine Dienstverhinderung durch Krankheit oder
infolge desselben Unfalles ein, so gilt sie für den Anspruch auf den Fortbezug des Monatsentgeltes und der Kinderzulage als
Fortsetzung der früheren Dienstverhinderung.“

Abs 6: „Das Monatsentgelt und die Kinderzulage ist dem Vertragsbediensteten bis zur Dauer eines Monates auch dann zu belassen,
wenn er nach wenigstens einmonatiger Dienstleistung durch andere wichtige seine Person betreffende Gründe ohne sein
Verschulden an der Dienstleistung gehindert wird. Hiebei ist das Monatsentgelt und die Kinderzulage während der ersten
2 Wochen in voller Höhe, darüber hinaus in der halben Höhe zu gewähren.“

Abs 8: „Hat der Vertragsbedienstete einen Anspruch auf Bezüge aus einem öffentlich-rechtlichen Dienstverhältnis, so kommen ihm
die Ansprüche nach den Abs. 1 und 2 höchstens für die Dauer von 4 Wochen zu.“

Abs 9: „Hat eine Dienstverhinderung wegen Unfall oder Krankheit ein Jahr gedauert, so kann das Dienstverhältnis mit Ablauf
dieser Frist durch den Dienstgeber gekündigt werden, es sei denn, dass vorher seine Fortsetzung vereinbart worden ist.“ Die
Dienstgeberin hat „spätestens drei Monate vor Ablauf der Frist nachweislich zu verständigen“; sonst „endet das Dienstverhältnis
drei Monate nach dieser Verständigung, sofern die/der Vertragsbedienstete bis dahin den Dienst nicht wieder angetreten hat und
vor Ablauf dieser Frist auch keine Verlängerung des Dienstverhältnisses vereinbart worden ist.“

**§ 24 Abs 9 ab 31. Dezember 2026 (LGBl. Nr. 126/2026 vom 30. Dezember 2026, Art 3 Z 1, § 43 Abs 25):** *Haben
Dienstverhinderungen wegen Unfall oder Krankheit oder aus den Gründen des Abs. 6 ein Jahr gedauert, so endet das
Dienstverhältnis mit Ablauf dieser Frist, es sei denn, dass vorher seine Fortsetzung vereinbart wurde. Bei der Berechnung der
einjährigen Frist gilt eine Dienstverhinderung, die innerhalb von sechs Monaten nach Wiederantritt des Dienstes eintritt, als
Fortsetzung der früheren Dienstverhinderung. Der Dienstgeber hat den Vertragsbediensteten spätestens drei Monate vor Ablauf
der Frist nachweislich vom bevorstehenden Ende des Dienstverhältnisses gemäß Satz 1 zu verständigen. Erfolgt die Verständigung
später, so endet das Dienstverhältnis drei Monate nach dieser Verständigung, sofern der Vertragsbedienstete bis dahin weder den
Dienst wieder angetreten hat noch eine Fortsetzung des Dienstverhältnisses vereinbart wurde.* Der Rest des Absatzes regelt, wann
die Verständigung nachweislich ist. Die oben zitierte Fassung des Abs 9 gilt für Jahresfristen, die vor dem 31. Dezember 2026
ablaufen.

## Geltungsbeginn

§ 24 steht in der Fassung, die seit dem 14. Oktober 2020 gilt (§ 43 Abs 17 GVBG, LGBl. Nr. 90/2020 änderte nur Abs 9).
Die Funktionen nehmen den Beginn der Dienstverhinderung als `stichtag` und geben für frühere Tage `none`; die Fassungen davor
sind nicht gelesen. Die neue Fassung des Abs 9 (LGBl. Nr. 126/2026) gilt seit dem 31. Dezember 2026; eine
Übergangsbestimmung dazu enthält sie nicht. `endeAbs9` rechnet daher: Läuft die Jahresfrist vor dem 31. Dezember 2026 ab, die
alte Fassung; beginnt die Verhinderung ab diesem Tag, die neue; liegt der Beginn davor und der Ablauf danach, ist das Ergebnis
nur dann bestimmt, wenn beide Fassungen dasselbe ergeben, sonst `offen`. Die Abs 1 bis 8 hat die Novelle nicht geändert.

## Lesarten

* **14 Tage Dienstdauer (Lesart):** „nach mindestens 14tägiger Dienstdauer“ heißt: Am Tag der Erkrankung hat der Dienst
  mindestens 14 volle Tage gedauert. Die Eingabe sind diese vollen Tage.
* **Monatsende:** Die Jahresfrist ab dem 29. Februar endet im Modell am 27. Februar des Folgejahres, der Monat des Abs 6 ab dem
  31. Jänner vor dem 28. Februar; beides folgt aus der Rechnung mit Monaten und ist eine Annahme.
* **Dauer in vollen Monaten:** 5 und 10 Jahre sind 60 und 120 volle Monate; die Zurechnung nach Abs 10 ist in der Eingabe
  enthalten.
* **Frist des Rückfalls (Abs 4):** Der letzte Tag der sechs Monate zählt mit (§ 902 Abs 2 ABGB analog); eine Verschiebung wegen
  Wochenende findet nicht statt, weil es um den Eintritt eines Ereignisses geht, nicht um eine Handlung.
* **Ohne Verständigung (neue Fassung, offen):** Ist gar nicht verständigt worden, endet nach der einen Lesart noch nichts, weil
  Satz 4 das Ende an die Verständigung knüpft, wenn sie spät kommt (der OGH zur alten Fassung: auch ein Ende von selbst
  verschiebt sich, 9ObA16/26g); nach der anderen endet das Dienstverhältnis nach Satz 1 mit Ablauf der Frist.
  `endeOhneVerstaendigung` gibt deshalb `offen`.
* **Übergang (Lesart):** Ohne Übergangsbestimmung gilt die alte Fassung für Jahresfristen, die vor dem 31. Dezember 2026
  ablaufen, die neue für Verhinderungen ab diesem Tag; dazwischen nur, was beide ergeben.
* **Ein Jahr und drei Monate (Abs 9):** Die Jahresfrist läuft bis zum Vortag des ersten Jahrestags. „Spätestens drei Monate vor
  Ablauf“ ist rechtzeitig, wenn drei Monate nach der Verständigung noch in die Frist fallen, verspätet, wenn sie nach dem Tag
  nach ihrem Ende liegen; am Tag danach ist die Zählweise offen, ebenso am Sonntag oder Montag nach einem Wochenende, auf das der letzte
  rechtzeitige Tag fällt (offene Lesart zur Verschiebung einer rückwärts gerechneten Frist; Feiertage sind nicht berücksichtigt).

## Rechtsprechung

* **OGH 27. 5. 2026, 9ObA16/26g** (`ECLI:AT:OGH0002:2026:009OBA00016.26G.0527.000`), zu § 24 Abs 9: Die Bestimmung sei
  »nur schwer verständlich«. Ob das Dienstverhältnis durch Kündigung oder von selbst endet, ließ der OGH offen. Ein Schreiben,
  das als Kündigung bezeichnet ist und von einer Kündigung spricht, ist eine Kündigung; bei begünstigten Behinderten braucht
  sie die vorherige Zustimmung des Behindertenausschusses (§ 8 Abs 2 BEinstG), ohne die sie unwirksam ist. Selbst bei
  einem Ende von selbst verschiebt sich das Ende, wenn nicht drei Monate davor verständigt wurde. `endeAbs9` rechnet die
  Lesart, dass bei rechtzeitiger Verständigung gekündigt werden muss; sie setzt eine wirksame Kündigung voraus. Die
  Entscheidung erging zur alten Fassung; seit dem 31. Dezember 2026 sagt der Text „endet“.
* Abfrage (RIS, 25. 12. 2026), Entscheidungstexte der Justiz zu ‚Gemeinde-Vertragsbedienstetengesetz‘ und
  ‚Gemeindevertragsbedienstetengesetz‘ mit ‚Entgeltfortzahlung‘ (keine Treffer) und ‚Dienstverhinderung‘ (1 und 4 Treffer),
  nur zum Teil gelesen. Rechtssätze der Justiz zu ‚Dienstverhinderung‘: keine Treffer.

## Befunde

* **Ab dem 31. Dezember 2026 endet das Dienstverhältnis von selbst (`stmk_neu_ohne_kuendigung`):** Bei rechtzeitiger
  Verständigung, einem Jahr Dienstverhinderung und ohne Fortsetzungsvereinbarung braucht die Gemeinde nicht mehr zu kündigen;
  nach der alten Fassung, so wie das Modell sie liest (der OGH ließ das offen), endete ohne Kündigung nichts.

* **Deckel für Beamtenbezüge (`stmk_bezuege_deckel`):** Wer Anspruch auf Bezüge aus einem öffentlich-rechtlichen
  Dienstverhältnis hat, bekommt Fortzahlung und Zuschuss höchstens vier Wochen; die Verlängerung für Kriegsbeschädigte ändert
  daran nichts.
* **Verspätete Verständigung verlängert das Dienstverhältnis (`stmk_verspaetet_ende_nach_ablauf`):** Verständigt die Gemeinde
  so spät, dass die drei Monate erst nach dem Tag nach dem Ablauf enden, liegt das Ende nach dem Ablauf des Jahres.

## Nicht modelliert

* Ob eine Kündigung wirksam ist (§ 35 mit § 33 Abs 3 GVBG: Form und Grund) und der besondere Kündigungsschutz
  (Mutter- und Väterschutz, Arbeitsplatz-Sicherungsgesetz, Behinderteneinstellungsgesetz, Personalvertretung).
* § 1 Abs 1 GVBG: Die Städte mit eigenem Statut sind ausgenommen (Annahme: eine andere steirische Gemeinde).
* § 24 Abs 3 (Ansprüche enden mit dem Ende des Dienstverhältnisses), Abs 5 (freiwillige Weitergewährung bei Dienstunfall),
  Abs 7 (Mutterschutz) und Abs 10 (Zurechnung früherer Dienstzeiten: Eingabe).
* § 24 Abs 6 letzter Satz (sinngemäße Anwendung des Abs 4: eine neuerliche Verhinderung aus denselben Gründen wird nicht
  zusammengezählt). Die Zusammenrechnung nach Abs 9 Satz 2 sagt `fortsetzungAbs9` nur dem Grunde nach; `jahresablauf` setzt
  eine ununterbrochene Verhinderung voraus, die Summe mehrerer Verhinderungen ist nicht gerechnet.
* § 39 (Sonderverträge). § 1 Abs 7: Sinngemäß gelten die in § 305 Abs 1 Z 6 und 7 Stmk L-DBR genannten Gesetze, das
  Steiermärkische Landesvertragsbedienstetengesetz 1974 (LGBl Nr 125, idF LGBl Nr 22/2002) und das als Landesgesetz geltende
  Vertragsbedienstetengesetz 1948 (idF LGBl Nr 52/2002). Ob sich daraus für die modellierten Regeln etwas ergibt, ist nicht
  geprüft.
* Der Kündigungsschutz begünstigter Behinderter (§§ 8 und 8a BEinstG: Zustimmung bzw. Verständigung des
  Behindertenausschusses, Ende frühestens drei Monate nach deren Einlangen).
* § 24 Abs 4 für den Zuschuss: Der Satz nennt nur den Fortbezug des Monatsentgeltes; ob er auch den Zuschuss zusammenzählt,
  sagt er nicht.
* §§ 24a, 25; § 14 Abs 3 steht in `StmkGVBG.Verbrauch`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 24 Abs 1, 2, 4, 6, 8, 9 GVBG (Steiermark) | `stmk_bezuege_deckel`, `stmk_neu_ohne_kuendigung`, `stmk_verspaetet_ende_nach_ablauf`

namespace AustrianLawLean.StmkGVBG.Entgeltfortzahlung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Erster Tag, für den das Modul gilt: § 24 in der Fassung seit dem 14. Oktober 2020. -/
def geltungsbeginn : Datum := ⟨2020, 10, 14⟩

/-- § 24 Abs 1 GVBG: Ursache der Dienstverhinderung. -/
inductive Ursache where
  /-- Unfall. -/
  | unfall
  /-- Krankheit. -/
  | krankheit
  deriving DecidableEq, Repr

/-- § 24 Abs 1 Satz 3 und 4 GVBG: Versorgungsbezug wegen einer Schädigung, deren Folge die Krankheit ist. `mde` ist die
Minderung der Erwerbsfähigkeit der Rente, `versehrtheit` die des Versehrtengeldes, in vom Hundert. -/
structure Beschaedigung where
  /-- Die Krankheit ist Folge einer Kriegsbeschädigung, einer gleichgehaltenen Schädigung oder der im Kampf für ein freies
  demokratisches Österreich erlittenen Schädigung. -/
  folge : Bool
  /-- Minderung der Erwerbsfähigkeit laut Rente. -/
  mde : Nat
  /-- Versehrtheit laut Versehrtengeld. -/
  versehrtheit : Nat
  deriving Repr

/-- § 24 Abs 1 GVBG: Faktor der Zeiträume in Halben (2 = einfach, 3 = um die Hälfte verlängert, 4 = doppelt). -/
def verlaengerungHalbe (b : Beschaedigung) : Nat :=
  if b.folge = false then 2
  else if 70 ≤ b.mde ∨ 70 ≤ b.versehrtheit then 4
  else if 50 ≤ b.mde ∨ 60 ≤ b.versehrtheit then 3
  else 2

/-- § 24 Abs 1 Satz 1 GVBG: Grunddauer nach der Dauer des Dienstverhältnisses in vollen Monaten. -/
def grunddauer (dienstMonate : Nat) : GemVBG.Frist :=
  if dienstMonate < 60 then .wochen 6
  else if dienstMonate < 120 then .monate 3
  else .monate 6

/-- Ergebnis zu § 24 Abs 1: kein Anspruch oder die Zeiträume (Grunddauer und Faktor in Halben). -/
inductive Fortzahlung where
  /-- Kein Anspruch auf Fortzahlung (Voraussetzung des Abs 1 fehlt). -/
  | keine
  /-- Ein Verschulden (Vorsatz oder grobe Fahrlässigkeit) ist offen. -/
  | offen
  /-- Fortzahlung bis zur Dauer `dauer` mal `faktorHalbe`/2, höchstens `deckelWochen` Wochen (§ 24 Abs 8). -/
  | bis (dauer : GemVBG.Frist) (faktorHalbe : Nat) (deckelWochen : Option Nat)
  deriving DecidableEq, Repr

/-- § 24 Abs 1 und 8 GVBG: Anspruch auf Fortzahlung. Die Verlängerung des Abs 1 gilt nur, „wenn die Krankheit die Folge“ der
Schädigung ist, also nicht beim Unfall. `dienstTage` sind die vollen Tage seit dem Antritt des Dienstes,
`verschuldet` die Wertung, ob Vorsatz oder grobe Fahrlässigkeit vorliegt, `beamtenbezuege` ein Anspruch auf Bezüge aus einem
öffentlich-rechtlichen Dienstverhältnis. `none` vor dem Geltungsbeginn. Der Ausschluss wegen zu kurzer Dienstdauer steht vor
der Wertung. -/
def fortzahlung (stichtag : Datum) (ursache : Ursache) (dienstTage dienstMonate : Nat) (verschuldet : Wertung)
    (b : Beschaedigung) (beamtenbezuege : Bool) : Option Fortzahlung :=
  if Datum.lt stichtag geltungsbeginn then none
  else some <|
    if ursache = .krankheit ∧ dienstTage < 14 then .keine
    else match verschuldet with
      | .ja => .keine
      | .offen => .offen
      | .nein => .bis (grunddauer dienstMonate) (if ursache = .krankheit then verlaengerungHalbe b else 2)
          (if beamtenbezuege then some 4 else none)

/-- § 24 Abs 2 GVBG: Zuschuss je Monat in Hundertstelcent: 49 vom Hundert von Monatsentgelt und Kinderzulage (in Cent) bei
Eintritt der Dienstverhinderung. Eine Rundung ordnet der Text nicht an. -/
def zuschussHundertstelCent (entgeltCent kinderzulageCent : Nat) : Nat := 49 * (entgeltCent + kinderzulageCent)

/-- § 24 Abs 4 GVBG: Die neue Dienstverhinderung gilt als Fortsetzung der früheren, wenn sie innerhalb von sechs Monaten
nach dem Wiederantritt eintritt und eine Krankheit ist oder auf denselben Unfall zurückgeht. `none` vor dem Geltungsbeginn. -/
def fortsetzung (stichtag wiederantritt : Datum) (krankheit desselbenUnfalls : Bool) : Option Bool :=
  if Datum.lt stichtag geltungsbeginn then none
  else some (decide ((krankheit = true ∨ desselbenUnfalls = true) ∧ Datum.le stichtag (Datum.plusMonate wiederantritt 6) = true))

/-- Ausgang des § 24 Abs 6 an einem Tag der Verhinderung. -/
inductive Belassung where
  /-- Monatsentgelt und Kinderzulage in voller Höhe. -/
  | voll
  /-- In halber Höhe. -/
  | halb
  /-- Die Dauer eines Monats ist überschritten, oder die Voraussetzungen fehlen. -/
  | keine
  /-- Das Verschulden ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- § 24 Abs 6 GVBG: andere wichtige persönliche Gründe. `dienstMonate` sind die vollen Monate der Dienstleistung vor der
Verhinderung, `beginn` ihr erster Tag, `tag` der fragliche Tag. Volle Höhe an den ersten 14 Tagen, halbe bis zum Vortag des
Tages einen Monat nach dem Beginn. `none` vor dem Geltungsbeginn oder wenn `tag` vor `beginn` liegt. -/
def belassung (beginn tag : Datum) (dienstMonate : Nat) (verschuldet : Wertung) : Option Belassung :=
  if Datum.lt beginn geltungsbeginn ∨ Datum.lt tag beginn = true then none
  else some <|
    if dienstMonate < 1 ∨ Datum.le (Datum.plusMonate beginn 1) tag = true then .keine
    else match verschuldet with
      | .ja => .keine
      | .offen => .offen
      | .nein => if Datum.le tag (Datum.plusTage beginn 13) then .voll else .halb

/-- § 24 Abs 9 GVBG: letzter Tag der einjährigen Dienstverhinderung (Vortag des ersten Jahrestags). -/
def jahresablauf (beginn : Datum) : Datum := Datum.vortag (Datum.plusJahre beginn 1)

/-- § 24 Abs 9 Satz 3 GVBG: Ist die Verständigung rechtzeitig (spätestens drei Monate vor Ablauf der Frist)? Offen am Tag, an
dem die drei Monate genau am Tag nach dem Ablauf enden (Zählweise), und am Sonntag oder Montag, wenn ein Samstag oder Sonntag
unmittelbar davor noch rechtzeitig war (ob sich eine rückwärts gerechnete Frist verschiebt, sagt der Text nicht). -/
def verstaendigungRechtzeitig (beginn verstaendigung : Datum) : Wertung :=
  let ende := Datum.plusMonate verstaendigung 3
  if Datum.le ende (jahresablauf beginn) then .ja
  else if ende = Datum.folgetag (jahresablauf beginn) then .offen
  else if Datum.wochentag verstaendigung = 6 ∧
      Datum.le (Datum.plusMonate (Datum.vortag verstaendigung) 3) (jahresablauf beginn) = true then .offen
  else if Datum.wochentag verstaendigung = 0 ∧
      Datum.le (Datum.plusMonate (Datum.vortag (Datum.vortag verstaendigung)) 3) (jahresablauf beginn) = true then .offen
  else .nein

/-- § 24 Abs 9 GVBG: Ende des Dienstverhältnisses nach dieser Bestimmung. -/
inductive EndeAbs9 where
  /-- Fortsetzung vereinbart, Dienst wieder angetreten, die Verhinderung kein Jahr gedauert oder (alte Fassung) trotz
  rechtzeitiger Verständigung nicht gekündigt. -/
  | keines
  /-- Mit Ablauf der Jahresfrist. -/
  | mitAblauf (tag : Datum)
  /-- Verspätete Verständigung: drei Monate nach ihr. -/
  | nachVerstaendigung (tag : Datum)
  /-- Die Rechtzeitigkeit ist offen. -/
  | offen
  deriving DecidableEq, Repr

/-- Erster Tag der Neufassung des § 24 Abs 9 (LGBl. Nr. 126/2026, § 43 Abs 25). -/
def neufassungAbs9 : Datum := ⟨2026, 12, 31⟩

/-- § 24 Abs 9 GVBG in der bis 30. Dezember 2026 geltenden Fassung. `gekuendigt`: die Gemeinde hat zum Ablauf der Frist gekündigt
(„kann … gekündigt werden“; ohne Kündigung kein Ende bei rechtzeitiger Verständigung). Die Übergangsfälle sind nur für Unfall und Krankheit gerechnet. -/
def endeAbs9Alt (beginn verstaendigung : Datum) (vereinbart wiederAngetreten gekuendigt : Bool) : EndeAbs9 :=
  if vereinbart = true then .keines
  else match verstaendigungRechtzeitig beginn verstaendigung with
    | .ja => if gekuendigt then .mitAblauf (jahresablauf beginn) else .keines
    | .offen => .offen
    | .nein => if wiederAngetreten then .keines else .nachVerstaendigung (Datum.plusMonate verstaendigung 3)

/-- § 24 Abs 9 GVBG in der Fassung LGBl. Nr. 126/2026: Bei rechtzeitiger Verständigung endet das Dienstverhältnis mit Ablauf der
Jahresfrist, ohne Kündigung. -/
def endeAbs9Neu (beginn verstaendigung : Datum) (vereinbart wiederAngetreten : Bool) : EndeAbs9 :=
  if vereinbart = true then .keines
  else match verstaendigungRechtzeitig beginn verstaendigung with
    | .ja => .mitAblauf (jahresablauf beginn)
    | .offen => .offen
    | .nein => if wiederAngetreten then .keines else .nachVerstaendigung (Datum.plusMonate verstaendigung 3)

/-- § 24 Abs 9 GVBG. `einJahrGedauert`: die Verhinderung hat bis zum Ablauf ein Jahr gedauert (Satz 1; ohne das kein Ende).
`vereinbart`: die Fortsetzung wurde vor dem Ablauf der maßgeblichen Frist vereinbart; `wiederAngetreten`: der Dienst wurde vor
Ablauf der drei Monate wieder angetreten (nur bei verspäteter Verständigung). `gekuendigt` zählt nur für die alte Fassung.
Welche Fassung gilt: Läuft die Jahresfrist vor dem 31. Dezember 2026 ab, die alte; beginnt die Verhinderung ab diesem Tag, die
neue; dazwischen nur, was beide ergeben, sonst `offen` (keine Übergangsbestimmung). `none` vor dem 14. Oktober 2020. Besonderer
Kündigungsschutz wird nicht geprüft. -/
def endeAbs9 (beginn verstaendigung : Datum) (einJahrGedauert vereinbart wiederAngetreten gekuendigt : Bool) :
    Option EndeAbs9 :=
  if Datum.lt beginn geltungsbeginn then none
  else some <|
    if einJahrGedauert = false then .keines
    else
      let alt := endeAbs9Alt beginn verstaendigung vereinbart wiederAngetreten gekuendigt
      let neu := endeAbs9Neu beginn verstaendigung vereinbart wiederAngetreten
      if Datum.lt (jahresablauf beginn) neufassungAbs9 then alt
      else if Datum.le neufassungAbs9 beginn then neu
      else if alt = neu then neu else .offen

/-- § 24 Abs 9 GVBG ohne jede Verständigung (neue Fassung): offen, ob das Dienstverhältnis mit dem Jahresablauf endet oder noch
nicht (siehe Kopf). Nur für Verhinderungen ab dem 31. Dezember 2026; für frühere `none`. -/
def endeOhneVerstaendigung (beginn : Datum) : Option EndeAbs9 :=
  if Datum.le neufassungAbs9 beginn then some .offen else none

/-- Grund einer weiteren Dienstverhinderung für die Zusammenrechnung nach Abs 9 Satz 2. -/
inductive Folgegrund where
  /-- Krankheit. -/
  | krankheit
  /-- Folge desselben Unfalles. -/
  | derselbeUnfall
  /-- Ein neuer Unfall. -/
  | andererUnfall
  /-- Andere wichtige persönliche Gründe nach Abs 6. -/
  | persoenlich
  deriving DecidableEq, Repr

/-- § 24 Abs 9 Satz 2 GVBG: Gilt eine Verhinderung, die am Tag `beginn` nach dem Wiederantritt eintritt, für die Jahresfrist als
Fortsetzung der früheren? Bis 30. Dezember 2026 nur Krankheit oder derselbe Unfall, seither jede Verhinderung wegen Unfall,
Krankheit oder aus den Gründen des Abs 6 (Satz 1); jeweils innerhalb von sechs Monaten (letzter Tag zählt mit). Tritt die
Verhinderung vor dem 31. Dezember 2026 ein und unterscheiden sich die Fassungen, ist `none`: Welche Fassung für eine später
ablaufende Jahresfrist zählt, sagt das Gesetz nicht. -/
def fortsetzungAbs9 (beginn wiederantritt : Datum) (grund : Folgegrund) : Option Bool :=
  if Datum.lt beginn geltungsbeginn then none
  else
    let inFrist := Datum.le beginn (Datum.plusMonate wiederantritt 6)
    let alt := inFrist && (grund == .krankheit || grund == .derselbeUnfall)
    if Datum.le neufassungAbs9 beginn then some inFrist
    else if alt = inFrist then some alt else none

/-! ## Sätze -/

/-- Grenze beidseitig (§ 24 Abs 1): im 59. Monat 6 Wochen, ab dem 60. drei Monate, ab dem 120. sechs Monate. -/
theorem stmk_grunddauer_grenzen :
    grunddauer 59 = .wochen 6 ∧ grunddauer 60 = .monate 3 ∧ grunddauer 119 = .monate 3 ∧
    grunddauer 120 = .monate 6 := by
  decide

/-- Die Fortzahlung wird mit der Dienstdauer nie kürzer. -/
theorem stmk_grunddauer_monoton (a b : Nat) (h : a ≤ b) :
    (grunddauer a).schluessel ≤ (grunddauer b).schluessel := by
  unfold grunddauer
  repeat' (first | split)
  all_goals (simp only [GemVBG.Frist.schluessel] <;> omega)

/-- Grenze beidseitig (§ 24 Abs 1): bei 49 v. H. Minderung einfach, bei 50 um die Hälfte verlängert, bei 70 doppelt;
beim Versehrtengeld erst ab 60. Ohne Folge der Schädigung einfach. -/
theorem stmk_verlaengerung_grenzen :
    verlaengerungHalbe ⟨true, 49, 0⟩ = 2 ∧ verlaengerungHalbe ⟨true, 50, 0⟩ = 3 ∧
    verlaengerungHalbe ⟨true, 70, 0⟩ = 4 ∧ verlaengerungHalbe ⟨true, 0, 59⟩ = 2 ∧
    verlaengerungHalbe ⟨true, 0, 60⟩ = 3 ∧ verlaengerungHalbe ⟨true, 0, 70⟩ = 4 ∧
    verlaengerungHalbe ⟨false, 100, 100⟩ = 2 := by
  decide

/-- Grenze beidseitig (§ 24 Abs 1): Krankheit nach 13 Tagen Dienst gibt keinen Anspruch, nach 14 Tagen schon; ein Unfall gibt ihn
schon am ersten Tag. -/
theorem stmk_wartezeit_grenze :
    fortzahlung ⟨2027, 1, 14⟩ .krankheit 13 0 .nein ⟨false, 0, 0⟩ false = some .keine ∧
    fortzahlung ⟨2027, 1, 15⟩ .krankheit 14 0 .nein ⟨false, 0, 0⟩ false = some (.bis (.wochen 6) 2 none) ∧
    fortzahlung ⟨2027, 1, 2⟩ .unfall 0 0 .nein ⟨false, 0, 0⟩ false = some (.bis (.wochen 6) 2 none) := by
  decide

/-- Beispiel: grobe Fahrlässigkeit schließt aus; eine offene Wertung bleibt offen, außer die Wartezeit fehlt. -/
example :
    fortzahlung ⟨2027, 2, 1⟩ .unfall 400 13 .ja ⟨false, 0, 0⟩ false = some .keine ∧
    fortzahlung ⟨2027, 2, 1⟩ .unfall 400 13 .offen ⟨false, 0, 0⟩ false = some .offen ∧
    fortzahlung ⟨2027, 2, 1⟩ .krankheit 5 0 .offen ⟨false, 0, 0⟩ false = some .keine := by
  decide

/-- Vor dem Geltungsbeginn sagt das Modell nichts. -/
example : fortzahlung ⟨2020, 10, 13⟩ .unfall 400 13 .nein ⟨false, 0, 0⟩ false = none := by decide

/-- § 24 Abs 8: Mit Beamtenbezügen höchstens vier Wochen, ob die Grunddauer sechs Wochen oder sechs Monate beträgt und auch
bei verdoppeltem Zeitraum. -/
theorem stmk_bezuege_deckel (dienstTage dienstMonate : Nat) (b : Beschaedigung) :
    fortzahlung ⟨2027, 1, 1⟩ .unfall dienstTage dienstMonate .nein b true
      = some (.bis (grunddauer dienstMonate) 2 (some 4)) := by
  have h : Datum.lt ⟨2027, 1, 1⟩ geltungsbeginn = false := by decide
  simp [fortzahlung, h]

/-- Beispiel: 2 000 Euro Entgelt und 100 Euro Kinderzulage ergeben 1 029 Euro Zuschuss. -/
example : zuschussHundertstelCent 200000 10000 = 1029 * 100 * 100 := by decide

/-- Grenze beidseitig (§ 24 Abs 4): Wiederantritt am 10. Jänner 2027, erneute Erkrankung am 10. Juli gilt als Fortsetzung,
am 11. Juli nicht; ein neuer Unfall gilt nie als Fortsetzung. -/
theorem stmk_rueckfall_grenze :
    fortsetzung ⟨2027, 7, 10⟩ ⟨2027, 1, 10⟩ true false = some true ∧
    fortsetzung ⟨2027, 7, 11⟩ ⟨2027, 1, 10⟩ true false = some false ∧
    fortsetzung ⟨2027, 2, 1⟩ ⟨2027, 1, 10⟩ false false = some false ∧
    fortsetzung ⟨2027, 2, 1⟩ ⟨2027, 1, 10⟩ false true = some true := by
  decide

/-- Grenze beidseitig (§ 24 Abs 6): Beginn 1. März 2027: am 14. März volle, am 15. März halbe Höhe, am 31. März noch halbe,
am 1. April keine mehr; ohne einen vollen Monat Dienst keine. -/
theorem stmk_belassung_grenzen :
    belassung ⟨2027, 3, 1⟩ ⟨2027, 3, 14⟩ 1 .nein = some .voll ∧
    belassung ⟨2027, 3, 1⟩ ⟨2027, 3, 15⟩ 1 .nein = some .halb ∧
    belassung ⟨2027, 3, 1⟩ ⟨2027, 3, 31⟩ 1 .nein = some .halb ∧
    belassung ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ 1 .nein = some .keine ∧
    belassung ⟨2027, 3, 1⟩ ⟨2027, 3, 2⟩ 0 .nein = some .keine ∧
    belassung ⟨2027, 3, 1⟩ ⟨2027, 3, 2⟩ 1 .offen = some .offen := by
  decide

/-- Beispiel: ein Tag vor dem Beginn der Verhinderung liegt außerhalb. -/
example : belassung ⟨2027, 3, 1⟩ ⟨2027, 2, 28⟩ 1 .nein = none := by decide

/-- Grenze beidseitig (§ 24 Abs 9): Verhinderung seit 1. März 2027, Jahresfrist bis 29. Februar 2028. Verständigung am
29. November 2027 rechtzeitig, am 30. November 2027 (drei Monate danach ist der 29. Februar 2028, der Ablauftag) noch
rechtzeitig, am 1. Dezember offen (1. März 2028), am 2. Dezember verspätet. -/
theorem stmk_verstaendigung_grenze :
    jahresablauf ⟨2027, 3, 1⟩ = ⟨2028, 2, 29⟩ ∧
    verstaendigungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 11, 30⟩ = .ja ∧
    verstaendigungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 12, 1⟩ = .offen ∧
    verstaendigungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 12, 2⟩ = .nein := by
  decide

/-- Beispiel (Rückwärtsfrist): Verhinderung seit 31. Jänner 2027, letzter rechtzeitiger Tag ist Samstag, 30. Oktober 2027; am
Montag, 1. November, ist offen, am Dienstag verspätet. -/
example : verstaendigungRechtzeitig ⟨2027, 1, 31⟩ ⟨2027, 10, 30⟩ = .ja ∧
    verstaendigungRechtzeitig ⟨2027, 1, 31⟩ ⟨2027, 11, 1⟩ = .offen ∧
    verstaendigungRechtzeitig ⟨2027, 1, 31⟩ ⟨2027, 11, 2⟩ = .nein := by decide +kernel

/-- Beispiel: Samstag, 28. Februar 2026, ist noch rechtzeitig; Sonntag und Montag sind offen. -/
example : verstaendigungRechtzeitig ⟨2025, 5, 31⟩ ⟨2026, 2, 28⟩ = .ja ∧
    verstaendigungRechtzeitig ⟨2025, 5, 31⟩ ⟨2026, 3, 1⟩ = .offen ∧
    verstaendigungRechtzeitig ⟨2025, 5, 31⟩ ⟨2026, 3, 2⟩ = .offen := by decide +kernel

/-- Beispiel (neue Fassung, Verhinderung ab 1. März 2027): rechtzeitig verständigt endet das Dienstverhältnis mit dem
Jahresablauf, auch ohne Kündigung; verspätet drei Monate nach der Verständigung; Wiederantritt (nur bei Verspätung) oder
Fortsetzungsvereinbarung verhindern das Ende. -/
example :
    endeAbs9 ⟨2027, 3, 1⟩ ⟨2027, 10, 1⟩ true false false false = some (.mitAblauf ⟨2028, 2, 29⟩) ∧
    endeAbs9 ⟨2027, 3, 1⟩ ⟨2027, 10, 1⟩ false false true true = some .keines ∧
    endeAbs9 ⟨2027, 3, 1⟩ ⟨2028, 1, 15⟩ true false false false = some (.nachVerstaendigung ⟨2028, 4, 15⟩) ∧
    endeAbs9 ⟨2027, 3, 1⟩ ⟨2028, 1, 15⟩ true false true false = some .keines ∧
    endeAbs9 ⟨2027, 3, 1⟩ ⟨2027, 10, 1⟩ true true false true = some .keines ∧
    endeAbs9 ⟨2027, 3, 1⟩ ⟨2027, 12, 1⟩ true false false true = some .offen ∧
    endeAbs9 ⟨2020, 3, 1⟩ ⟨2020, 10, 1⟩ true false false true = none := by
  decide

/-- Beispiel (alte Fassung, Jahresfrist bis 29. Februar 2024): ohne Kündigung kein Ende. -/
example :
    endeAbs9 ⟨2023, 3, 1⟩ ⟨2023, 10, 1⟩ true false false false = some .keines ∧
    endeAbs9 ⟨2023, 3, 1⟩ ⟨2023, 10, 1⟩ true false false true = some (.mitAblauf ⟨2024, 2, 29⟩) := by
  decide

/-- Beide Seiten der Grenze: Läuft die Jahresfrist am 30. Dezember 2026 ab, gilt die alte Fassung (ohne Kündigung kein Ende), läuft
sie am 31. Dezember ab, sind die Fassungen verschieden und der Fall offen; mit Kündigung ergeben beide dasselbe; ab einem Beginn
am 31. Dezember 2026 gilt die neue. -/
theorem stmk_abs9_uebergang :
    jahresablauf ⟨2025, 12, 31⟩ = ⟨2026, 12, 30⟩ ∧
    endeAbs9 ⟨2025, 12, 31⟩ ⟨2026, 6, 1⟩ true false false false = some .keines ∧
    jahresablauf ⟨2026, 1, 1⟩ = ⟨2026, 12, 31⟩ ∧
    endeAbs9 ⟨2026, 1, 1⟩ ⟨2026, 6, 1⟩ true false false false = some .offen ∧
    endeAbs9 ⟨2026, 1, 1⟩ ⟨2026, 6, 1⟩ true false false true = some (.mitAblauf ⟨2026, 12, 31⟩) ∧
    endeAbs9 ⟨2026, 12, 30⟩ ⟨2027, 6, 1⟩ true false false false = some .offen ∧
    endeAbs9 ⟨2026, 12, 31⟩ ⟨2027, 6, 1⟩ true false false false = some (.mitAblauf ⟨2027, 12, 30⟩) := by
  decide +kernel

/-- § 24 Abs 9 Satz 1 und 3 (neue Fassung): Für jede Verhinderung ab dem 31. Dezember 2026, die ein Jahr gedauert hat, und jede
rechtzeitige Verständigung endet das Dienstverhältnis ohne Fortsetzungsvereinbarung mit dem Jahresablauf, ohne dass es auf eine
Kündigung ankommt. -/
theorem stmk_neu_ohne_kuendigung (beginn verstaendigung : Datum) (wiederAngetreten gekuendigt : Bool)
    (h0 : Datum.lt beginn geltungsbeginn = false) (h1 : Datum.lt (jahresablauf beginn) neufassungAbs9 = false)
    (h2 : Datum.le neufassungAbs9 beginn = true) (hv : verstaendigungRechtzeitig beginn verstaendigung = .ja) :
    endeAbs9 beginn verstaendigung true false wiederAngetreten gekuendigt
      = some (.mitAblauf (jahresablauf beginn)) := by
  simp [endeAbs9, endeAbs9Neu, h0, h1, h2, hv]

/-- Beispiel: Anwendung auf eine Verhinderung seit 1. März 2027 mit Verständigung am 1. Oktober. -/
example : endeAbs9 ⟨2027, 3, 1⟩ ⟨2027, 10, 1⟩ true false false false = some (.mitAblauf (jahresablauf ⟨2027, 3, 1⟩)) :=
  stmk_neu_ohne_kuendigung _ _ _ _ (by decide) (by decide) (by decide) (by decide)

/-- Ohne Verständigung: für die neue Fassung offen, davor nicht beantwortet. -/
example : endeOhneVerstaendigung ⟨2026, 12, 31⟩ = some .offen ∧ endeOhneVerstaendigung ⟨2026, 12, 30⟩ = none := by decide

/-- Beide Seiten (§ 24 Abs 9 Satz 2): Wiederantritt am 10. Jänner 2027. Ein neuer Unfall und eine Verhinderung aus persönlichen
Gründen zählen nun mit, bis einschließlich 10. Juli; davor zählten nur Krankheit und derselbe Unfall. -/
theorem stmk_abs9_zusammenrechnung :
    fortsetzungAbs9 ⟨2027, 7, 10⟩ ⟨2027, 1, 10⟩ .andererUnfall = some true ∧
    fortsetzungAbs9 ⟨2027, 7, 10⟩ ⟨2027, 1, 10⟩ .persoenlich = some true ∧
    fortsetzungAbs9 ⟨2027, 7, 11⟩ ⟨2027, 1, 10⟩ .krankheit = some false ∧
    fortsetzungAbs9 ⟨2026, 12, 31⟩ ⟨2026, 11, 1⟩ .persoenlich = some true ∧
    fortsetzungAbs9 ⟨2026, 12, 30⟩ ⟨2026, 11, 1⟩ .persoenlich = none ∧
    fortsetzungAbs9 ⟨2026, 12, 30⟩ ⟨2026, 11, 1⟩ .krankheit = some true ∧
    fortsetzungAbs9 ⟨2026, 12, 30⟩ ⟨2026, 1, 1⟩ .persoenlich = some false := by
  decide +kernel

/-- § 24 Abs 9 Satz 4: Ist die Verständigung verspätet, so liegt das Ende drei Monate nach ihr nach dem Ablauf des Jahres (für
jeden Beginn und jeden Verständigungstag). -/
theorem stmk_verspaetet_ende_nach_ablauf (beginn verstaendigung : Datum)
    (h : verstaendigungRechtzeitig beginn verstaendigung = .nein) :
    Datum.lt (jahresablauf beginn) (Datum.plusMonate verstaendigung 3) = true := by
  unfold verstaendigungRechtzeitig at h
  dsimp only at h
  split at h
  · contradiction
  · rename_i hle
    generalize Datum.plusMonate verstaendigung 3 = e at hle ⊢
    generalize jahresablauf beginn = a at hle ⊢
    simp only [Datum.le, Datum.lt, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at hle ⊢
    omega

/-- Beispiel: Anwendung auf die verspätete Verständigung am 15. Jänner 2028. -/
example : Datum.lt (jahresablauf ⟨2027, 3, 1⟩) (Datum.plusMonate ⟨2028, 1, 15⟩ 3) = true :=
  stmk_verspaetet_ende_nach_ablauf _ _ (by decide)

/-- Beispiel: Anwendung des Deckels auf zehn Jahre Dienst: höchstens vier Wochen. -/
example : fortzahlung ⟨2027, 1, 1⟩ .unfall 4000 130 .nein ⟨true, 80, 0⟩ true
    = some (.bis (.monate 6) 2 (some 4)) :=
  stmk_bezuege_deckel 4000 130 ⟨true, 80, 0⟩

/-- § 24 Abs 1 Satz 3 und 4: Die Verlängerung trifft die Krankheit, nicht den Unfall. -/
example : fortzahlung ⟨2027, 1, 1⟩ .krankheit 4000 130 .nein ⟨true, 80, 0⟩ false = some (.bis (.monate 6) 4 none) ∧
    fortzahlung ⟨2027, 1, 1⟩ .unfall 4000 130 .nein ⟨true, 80, 0⟩ false = some (.bis (.monate 6) 2 none) := by decide

/-- Beispiel: Anwendung der Monotonie: nach 130 Monaten nicht kürzer als nach 30. -/
example : (grunddauer 30).schluessel ≤ (grunddauer 130).schluessel := stmk_grunddauer_monoton 30 130 (by decide)

end AustrianLawLean.StmkGVBG.Entgeltfortzahlung
