import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.GrundverkehrFrist
import AustrianLawLean.Grundlagen.Lebensalter

/-!
# Burgenland: Mindestabstände zu fremden Grundstücken (Pflanzung, Weinstock, Zaun, Auftrag)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Burgenland, Gesetzesnummer 10000221, Gesamttext in Kraft am 1. Jänner 2027 (Abruf 31. Dezember 2026,
Zwischenspeicher `.ris-cache/GF_LrBgld_10000221_2027-01-01.html`). Dokumentnummern: § 1 `LBG12003379`, § 2 `LBG12003380`,
§ 3 `LBG12003381`, § 4 `LBG12003382`, § 5 `LBG12003383`, § 6 `LBG12003384`, § 7 `LBG40002141` (seit 1. 1. 2002), § 8 `LBG12003386`,
§ 9 `LBG12003387`. Die Fassung des § 7 bis 31. 12. 2001 (`LBG12003385`) ist nicht gelesen: für Tage davor gibt `strafrahmenCent` `none`.
Der Wortlaut hat in § 7 »zu betrafen« (so im RIS; gelesen, nicht geändert).

## Annahmen (Lesarten)

* Die Tabelle des § 1 Abs 1 nennt „Birnen auf Sämling“ (3 m) und daneben „Birnen und Quitten“ (1,5 m). Gelesen wird: die
  Sämlingsbirne steht in der spezielleren Zeile, jede andere Birne fällt unter die Zeile 1,5 m (Lesart). Der Wortlaut würde für
  Sämlingsbirnen zwei Werte nennen; das ist ein Befund, keine Entscheidung des Modells.
* „Spaliere und Spindeln aller Obstarten“ (1 m) geht den Unterlagen-Zeilen vor (Lesart): ein Spalier an Obst ist 1 m, auch wenn
  die Unterlage eine andere Zeile hätte. Nüsse zählen zum Obst (Lesart). Für sonstige Gehölze gilt die Zeile ‚sonstige‘ auch als Spalier.
* Die Landwirtschaft des Nachbargrundstücks (nach Beschaffenheit oder Art der tatsächlichen Verwendung, § 1 Abs 1) ist Wertungseingabe ohne
  Voreinstellung. Ist sie `nein`, regelt dieses Gesetz den Fall nicht; das ist ‚nicht geregelt‘ und nie ‚erlaubt‘.
* Spaliere am Fahrweg (§ 1 Abs 2 zweiter Satz): Der Satz nennt „Spalieren und Spindeln“ ohne den Zusatz „aller Obstarten“. Ob die
  1,5 m auch für Spaliere gelten, die kein Obst tragen, sagt der Text nicht; `fahrwegAbstand` gibt dort `offen`.
* Wuchshöhen in Zentimetern; „bis 2 m“ heißt höchstens 200 cm (Grenze eingeschlossen), „über 5 m“ heißt mehr als 500 cm.
* Der Weinstock-Satz (§ 2 Abs 1 zweiter Satz) gilt, wenn der durchschnittliche Reihenabstand mehr als 200 cm beträgt, und
  verlangt dann mindestens die halbe Reihenentfernung zur Grenze, gemessen von der Randreihe (Lesart der Randreihe als Messpunkt).
* § 8 Abs 2 (Jahresfrist für den Auftrag, eine Frist der Behörde): der Jahrestag der Beendigung ist noch rechnerisch in der
  Frist. Ob das Fristende an einem Samstag, Sonntag oder Feiertag rückt (§ 33 AVG, § 903 ABGB), und die Hemmung vom 22. März bis
  30. April 2020 (COVID-19-VwBG) samt dem Zuschlag für Entscheidungsfristen rechnet `GrundverkehrFrist.behoerdenfrist` (ob die
  Jahresfrist eine solche Frist ist, ist nicht entschieden); zwischen dem rechnerischen und dem spätesten Ende ist es `offen`.

* **Zaun am Fahrweg (§ 5 Abs 2):** „Umzäunungen nach Abs. 1“ wird als Zaun neben landwirtschaftlich gewidmeten Grundstücken gelesen
  (`zaunFahrweg` verlangt die Eingabe `landw`). Ob Abs 2 jeden Zaun am Fahrweg meint, sagt der Wortlaut nicht eindeutig.

## Rechtsprechung

* VwGH 18. 1. 1991, 90/18/0183, ECLI:AT:VWGH:1991:1990180183.X02 (am RIS-Text gelesen): Weder § 8 Abs 1 noch eine andere Stelle des Gesetzes
  räumt dem Nachbarn einen Rechtsanspruch auf einen Auftrag ein, auch nicht auf Beiziehung im Verfahren. Das Modell kennt keine Parteistellung
  des Nachbarn; `auftrag` beantwortet nur, ob der Auftrag rechtlich möglich ist.
* Nicht gelesen und deshalb nicht als Beleg zitiert: VwGH 93/07/0128 (Zaun) und 2003/07/0120.

## Befunde

* Ein Apfelbaum auf stark wachsender Unterlage braucht 4 m, auf mittelstarker 2 m, auf schwacher 1,5 m (`apfel_stark_grenze`,
  `apfel_schwach_grenze`). Eine Sämlingsbirne braucht 3 m; eine Birne auf anderer Unterlage braucht 1,5 m (Lesart).
* Ein Weinstock in einer Kultur mit 240 cm Reihenabstand braucht 120 cm zur Grenze, nicht 100 cm; ist der Reihenabstand 200 cm,
  reichen 100 cm (`wein_240_120`, `wein_200_100`, `wein_201_100`).
* Ein Zaun in einer Grünfläche neben landwirtschaftlich gewidmeten Grundstücken braucht 50 cm; ein Zaun entlang eines Fahrweges
  wird ab Fahrwegmitte mit 3 m gemessen (`zaun_49`, `zaun_50`, `zaun_fahrweg_299`).
* Einen zu geringen Abstand lässt § 3 zu: gleicher Eigentümer (Ehegatte eingeschlossen) oder eine Bewilligung mit Antrag,
  schriftlicher Zustimmung und ohne erwartete Beeinträchtigung (`ausnahme_gleich`, `ausnahme_offen`). Daneben nimmt § 6 bestimmte
  Auspflanzungen ganz vom Gesetz aus (Böschungen und Verkehrsanlagen, längs von Forstflächen, Grenzbäume; `anwendung`).
* Steht die Landwirtschaft des Nachbargrundstücks nicht mit `ja` fest, weist `pflanzung` nie ‚zulässig‘ aus (`nicht_geregelt_nie_erlaubt`).
* Der Auftrag nach § 8 hängt an einer Jahresfrist. Am Jahrestag der Beendigung (1. Juni 2027) ist die Kenntnis noch rechtzeitig,
  am folgenden Tag nicht mehr (`frist_jahrestag`, `frist_nach`), sofern kein freier Tag das Ende verschiebt.
* Wer am Tattag das 14. Lebensjahr noch nicht vollendet hat, begeht keine Übertretung (§ 4 Abs 1 VStG, tagesgenau nach VwGH 84/03/0354,
  `strafbar_grenze`).
* Die Strafe nach § 7 (bis 1.090 Euro) gilt seit 1. 1. 2002; für frühere Tage ist die Höhe nicht gelesen (`bgld_strafrahmen_vorher`).

## Nicht modelliert

@nicht-modelliert 10000221/p2@LBG12003380/abs1/satz3: gleicher Abstand bei Umwandlung und Nachpflanzung; `weinAbstandReicht` rechnet den Abstand, der Anlass ist nicht Eingabe, die Folge ist dieselbe.
@nicht-modelliert 10000221/p2@LBG12003380/abs2: Begriff der Umwandlung; ändert die Abstandsregel nicht.
@nicht-modelliert 10000221/p4@LBG12003382: Messweise (Mitte des Stammes, Triebe, Mitte des Stockes); Eingabe ist der so gemessene Abstand.

* § 3 Abs 2: die Bewilligung nach Antrag ist als Verknüpfung der drei Eingaben modelliert, nicht die Verfahrensschritte.
* § 7: Verjährung nach dem VStG ist nicht gelesen.
* § 8 Abs 1 (Auftrag mit „angemessener Frist“): die Frist des Auftrags steht im Bescheid, keine Rechenregel. Der Nutzungsberechtigte
  (privatrechtlich befugt) ist keine eigene Eingabe; der Auftrag wird hier nur dem Eigentümer zugeordnet.
* **Daneben gilt das ABGB:** § 364 Abs 3 (Entzug von Licht oder Luft durch Bäume eines Nachbarn, soweit er das ortsübliche Maß übersteigt und
  unzumutbar beeinträchtigt; Landesgesetze zum Schutz von oder vor Pflanzen bleiben unberührt), § 421 (Eigentum am Baum nach dem Stamm) und § 422
  (Überhang und eindringende Wurzeln entfernen, fachgerecht und schonend); siehe `ABGB.Nachbarrecht`.

## Geltungsbeginn

Die geltende Fassung der Paragraphen gilt seit 9. März 1989 (RIS-Fassungsdatum `fassungBeginn`); der gelesene Text hat keine
eigene Inkrafttretensregel. Die Fassung von § 7 gilt seit 1. Jänner 2002 (Euro-Betrag). Für Tage davor antwortet `strafrahmenCent`
mit `none`, und die Pflanzung-Funktionen sind für die Fassung ab 1989 gedacht.

-/

namespace AustrianLawLean.BgldMindestabstaende
-- Modultabelle: §§ 1 bis 9 Burgenländisches Gesetz über die Mindestabstände zu fremden Grundstücken (Gesetzesnummer 10000221) | `apfel_stark_grenze`, `wein_240_120`, `zaun_49`, `frist_jahrestag`

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Beginn der geltenden Fassung laut RIS: 9. März 1989. -/
def fassungBeginn : Datum := ⟨1989, 3, 9⟩

/-- Strafrahmen des § 7 in Cent: bis zu 1.090 Euro, seit 1. Jänner 2002; für den Stichtag davor `none`.

    @key 10000221/p7@LBG40002141/s1 -/
def strafrahmenCent (stichtag : Datum) : Option Nat :=
  if Datum.le ⟨2002, 1, 1⟩ stichtag then some 109000 else none

/-- Ergebnis einer Abstandsregel: Die Mindestentfernung in cm, oder das Gesetz regelt den Fall nicht, oder offen. -/
inductive Ergebnis where
  | cm (n : Nat)
  | nichtGeregelt
  | offen
  deriving DecidableEq, Repr

/-- Ergebnis einer Pflanzung, eines Zauns oder einer Ausnahme: zulässig, unzulässig, nicht geregelt oder offen. -/
inductive Pflanzung where
  | zulaessig
  | unzulaessig
  | nichtGeregelt
  | offen
  deriving DecidableEq, Repr

/-- Wurzelunterlage bei Äpfeln und Birnen (§ 1 Abs 1 Z 2 bis 5). -/
inductive Unterlage where
  | stark
  | mittel
  | schwach
  | samling
  | unbekannt
  deriving DecidableEq, Repr

/-- Gehölz nach der Tabelle des § 1 Abs 1. -/
inductive Gehoelz where
  | nuesse
  | kirschen
  | steinobst
  | marillen
  | apfel (unterlage : Unterlage)
  | birne (unterlage : Unterlage)
  | quitte
  | sonstige (wuchshoeheCm : Nat)
  deriving DecidableEq, Repr

/-- Erziehungsform: frei wachsend oder Spalier bzw. Spindel. -/
inductive Erziehung where
  | freistehend
  | spalier
  deriving DecidableEq, Repr

/-- Obst im Sinn des § 1 Abs 1 Z 1 bis 6 (Lesart: Nüsse zählen dazu). -/
def istObst : Gehoelz → Bool
  | .sonstige _ => false
  | _ => true

/-- Mindestabstand nach der Tabelle des § 1 Abs 1 für eine frei wachsende Pflanze. -/
def abstandFrei : Gehoelz → Ergebnis
  | .nuesse => .cm 500
  | .kirschen => .cm 400
  | .steinobst => .cm 200
  | .marillen => .cm 300
  | .apfel .stark => .cm 400
  | .apfel .mittel => .cm 200
  | .apfel .schwach => .cm 150
  | .apfel .samling => .offen
  | .apfel .unbekannt => .offen
  | .birne .samling => .cm 300
  | .birne .unbekannt => .offen
  | .birne _ => .cm 150
  | .quitte => .cm 150
  | .sonstige h =>
    if h ≤ 200 then .cm 100 else if h ≤ 300 then .cm 150 else if h ≤ 500 then .cm 250 else .cm 300

/-- Mindestabstand nach § 1 Abs 1 (Spalier und Spindel gehen vor, Lesart).

    @key 10000221/p1@LBG12003379/abs1 -/
def abstandCm : Erziehung → Gehoelz → Ergebnis
  | .spalier, g => if istObst g then .cm 100 else abstandFrei g
  | .freistehend, g => abstandFrei g

/-- Ist die Regel `w` erfüllt, gilt `p`; ist sie `nein`, regelt dieses Gesetz den Fall nicht; ist sie offen, bleibt es offen. -/
def unter (w : Wertung) (p : Pflanzung) : Pflanzung :=
  match w, p with
  | ja, p => p
  | nein, _ => .nichtGeregelt
  | offen, .nichtGeregelt => .nichtGeregelt
  | offen, _ => .offen

/-- Vergleich eines Mindestabstands mit dem tatsächlichen Abstand in cm (Grenze eingeschlossen). -/
def grenzPruefung : Ergebnis → Nat → Pflanzung
  | .cm n, ist => if n ≤ ist then .zulaessig else .unzulaessig
  | .nichtGeregelt, _ => .nichtGeregelt
  | .offen, _ => .offen

/-- § 1 Abs 1: Pflanzung an der Grenze zu einem landwirtschaftlich genutzten Nachbargrundstück. `landw` ist die Eingabe,
    ob das Nachbargrundstück nach seiner Beschaffenheit oder der Art seiner tatsächlichen Verwendung der landwirtschaftlichen Nutzung
    gewidmet ist. -/
def pflanzung (landw : Wertung) (e : Erziehung) (g : Gehoelz) (istCm : Nat) : Pflanzung :=
  unter landw (grenzPruefung (abstandCm e g) istCm)


/-- Pflanzung am Stichtag: vor dem Beginn der Fassung von 1989 gibt es keine Regel (`none`). -/
def pflanzungAm (stichtag : Datum) (landw : Wertung) (e : Erziehung) (g : Gehoelz) (istCm : Nat) : Option Pflanzung :=
  if Datum.le fassungBeginn stichtag then some (pflanzung landw e g istCm) else none

/-- § 2 Abs 1 zweiter Satz: Weinstöcke. Bei einem Reihenabstand von mehr als 200 cm genügt die halbe Reihenentfernung zur Grenze,
    sonst 100 cm. Ohne Bedingung der Landwirtschaft (§ 2 Abs 1 nennt keine).

    @key 10000221/p2@LBG12003380/abs1/satz1
    @key 10000221/p2@LBG12003380/abs1/satz2
    @key 10000221/p2@LBG12003380/abs3 -/
def weinAbstandReicht (reihenCm abstandCm : Nat) : Bool :=
  if 200 < reihenCm then decide (reihenCm ≤ 2 * abstandCm) else decide (100 ≤ abstandCm)

/-- § 3 Abs 2: die Bewilligung eines geringeren Abstands verlangt Antrag, dass keine Beeinträchtigung zu erwarten ist, und die
    schriftliche Zustimmung. Alle drei Eingaben sind Pflicht; ein `nein` schlägt ein `offen`. -/
def bewilligungMoeglich (antrag beeintraechtigungAusgeschlossen zustimmung : Wertung) : Wertung :=
  und antrag (und beeintraechtigungAusgeschlossen zustimmung)

/-- § 3 Abs 1 und 2 (ebenso sinngemäß für Zäune nach § 5 Abs 1): Gleicher Eigentümer oder eine Bewilligung lassen einen zu geringen
    Abstand zu. Liegt der Abstand schon ein (`zulaessig`), braucht es keinen Grund. Lesart: „sinngemäß“ in § 5 Abs 1 übernimmt beide
    Ausnahmen.

    @key 10000221/p3@LBG12003381/abs1
    @key 10000221/p3@LBG12003381/abs2
    @key 10000221/p5@LBG12003383/abs1/satz2 -/
def mitAusnahme (gleicherEigentuemer bewilligt : Wertung) (grund : Pflanzung) : Pflanzung :=
  match grund with
  | .zulaessig => .zulaessig
  | .nichtGeregelt => .nichtGeregelt
  | .offen => if gleicherEigentuemer = ja ∨ bewilligt = ja then .zulaessig else .offen
  | .unzulaessig =>
    if gleicherEigentuemer = ja ∨ bewilligt = ja then .zulaessig
    else if gleicherEigentuemer = nein ∧ bewilligt = nein then .unzulaessig
    else .offen

/-- § 5 Abs 1: Zaun in einer Grünfläche neben einem landwirtschaftlich gewidmeten Grundstück, mindestens 50 cm vom Nachbarn.
    `gruen` und `landw` sind Eingaben; nur beide `ja` machen die Regel anwendbar.

    @key 10000221/p5@LBG12003383/abs1/satz1 -/
def zaun (gruen landw : Wertung) (istCm : Nat) : Pflanzung :=
  unter (und gruen landw) (if 50 ≤ istCm then .zulaessig else .unzulaessig)

/-- § 5 Abs 2: Zaun entlang eines Fahrweges, mindestens 3 m von der Fahrwegmitte.

    @key 10000221/p5@LBG12003383/abs2 -/
def zaunFahrweg (gruen landw entlangFahrweg : Wertung) (vonMitteCm : Nat) : Pflanzung :=
  unter (und (und gruen landw) entlangFahrweg) (if 300 ≤ vonMitteCm then .zulaessig else .unzulaessig)

/-- § 1 Abs 2: Abstand zur Grenze eines Fahrweges in einer Grünfläche. Spalier und Spindel an Obst: 1,5 m; an anderen
    Gehölzen `offen` (siehe Annahmen).

    @key 10000221/p1@LBG12003379/abs2/satz1
    @key 10000221/p1@LBG12003379/abs2/satz2 -/
def fahrwegAbstand : Erziehung → Gehoelz → Ergebnis
  | .spalier, g => if istObst g then .cm 150 else .offen
  | .freistehend, g => abstandCm .freistehend g

/-- § 1 Abs 2: Pflanzung in einer Grünfläche am Fahrweg. -/
def fahrwegPflanzung (gruen : Wertung) (e : Erziehung) (g : Gehoelz) (istCm : Nat) : Pflanzung :=
  unter gruen (grenzPruefung (fahrwegAbstand e g) istCm)

/-- § 6 Abs 1 und 2: Ausnahmen für Schutzpflanzungen (Böschung, Verkehrsanlage), längs von Forstflächen und Grenzbäume. Gilt nur
    für Pflanzungen nach §§ 1 und 2, nicht für Zäune nach § 5.

    @key 10000221/p6@LBG12003384/abs1
    @key 10000221/p6@LBG12003384/abs2 -/
def ausgenommen (schutz forstflaeche grenzbaum : Wertung) : Wertung :=
  oder schutz (oder forstflaeche grenzbaum)

/-- Wendet eine Ausnahme auf eine Pflanzung an: ist sie erfüllt, regelt dieses Gesetz den Fall nicht; ist sie offen, bleibt es
    offen, außer die Pflanzung ist ohnehin nicht geregelt. -/
def anwendung (ausnahme : Wertung) (p : Pflanzung) : Pflanzung :=
  match ausnahme with
  | ja => .nichtGeregelt
  | nein => p
  | offen => match p with
    | .nichtGeregelt => .nichtGeregelt
    | _ => .offen

/-- Wann eine Pflanzung oder ein Zaun ein Verstoß ist (§ 7 lit a bis c, § 8 Abs 1 Voraussetzung). `nichtGeregelt` ist
    nicht ‚kein Verstoß‘, sondern offen: Ob daneben anderes Recht den Fall erfasst, prüft das Modell nicht (vorsichtige Lesart; bei
    einer Ausnahme nach § 6 sagt der Text dagegen selbst, dass das Gesetz nicht gilt, dort `nein`).

    @key 10000221/p7@LBG40002141/t1/satz1
    @key 10000221/p7@LBG40002141/lita
    @key 10000221/p7@LBG40002141/litb
    @key 10000221/p7@LBG40002141/litc -/
def verstoss (p : Pflanzung) : Wertung :=
  match p with
  | .unzulaessig => ja
  | .zulaessig => nein
  | .nichtGeregelt => offen
  | .offen => offen

/-- § 7 mit § 4 Abs 1 VStG (Übertretung): ein Verstoß (`verstoss`, Ergebnis von `verstossNachAusnahme`) ist strafbar, wenn die Person am Tattag
    das 14. Lebensjahr vollendet hatte (`geburt`, tagesgenau). -/
def strafbar (geburt tat : Datum) (verstoss : Wertung) : Wertung :=
  und (ofBool (Datum.vollendetNachAblauf geburt tat 14)) verstoss

/-- § 8 Abs 2: der Auftrag ist nicht mehr zu erteilen, wenn die Behörde nicht innerhalb eines Jahres ab Beendigung Kenntnis erhält.
    Rechnerisches Ende: der Jahrestag; Verschiebung eines freien Endes und Frühjahr 2020 nach `behoerdenfrist` (offen dazwischen).

    @key 10000221/p8@LBG12003386/abs2 -/
def kenntnisInFrist (beendigung kenntnis : Datum) : Wertung :=
  GrundverkehrFrist.behoerdenfrist beendigung (Datum.plusJahre beendigung 1) kenntnis

/-- § 6 Abs 1 und 2 vor § 7: liegt eine Ausnahme (Schutz, Forst, Grenzbaum) vor, ist kein Verstoß nach diesem Gesetz gegeben (`nein`).
    Gilt die Ausnahme nicht (`nein`), entscheidet die Pflanzung. Bei offener Ausnahme ist nur ein Ergebnis `nein`, wenn schon die
    Pflanzung keinen Verstoß hat. Für Zäune (§ 5) gilt § 6 nicht; dort ist die Eingabe `nein`. -/
def verstossNachAusnahme (ausnahme : Wertung) (p : Pflanzung) : Wertung :=
  match ausnahme with
  | ja => nein
  | nein => verstoss p
  | offen => match verstoss p with
    | nein => nein
    | _ => offen

/-- § 8 Abs 1 und 2: der Auftrag ist möglich, wenn ein Verstoß vorliegt und die Behörde rechtzeitig Kenntnis hatte.

    @key 10000221/p8@LBG12003386/abs1 -/
def auftrag (ausnahme : Wertung) (p : Pflanzung) (beendigung kenntnis : Datum) : Wertung :=
  und (verstossNachAusnahme ausnahme p) (kenntnisInFrist beendigung kenntnis)

/-- § 9: Weingartenkulturen vor Inkrafttreten fallen unter §§ 2, 3 und 8.

    @key 10000221/p9@LBG12003387/t1 -/
def altAnlage (ausgepflanzt : Datum) : Bool :=
  Datum.lt ausgepflanzt fassungBeginn

/-! ## Sätze -/

/-- Eine Pflanzung, deren Einstufung der Landwirtschaft offen ist oder die das Gesetz nicht regelt, ist nie als zulässig ausgewiesen. -/
theorem nicht_geregelt_nie_erlaubt (landw : Wertung) (h : landw ≠ ja) (e : Erziehung) (g : Gehoelz) (n : Nat) :
    pflanzung landw e g n ≠ .zulaessig := by
  cases landw with
  | ja => exact absurd rfl h
  | nein => simp [pflanzung, unter]
  | offen =>
    unfold pflanzung unter
    cases grenzPruefung (abstandCm e g) n <;> simp

/-- Mehr Abstand macht eine zulässige Weinstockpflanzung nicht unzulässig. -/
theorem wein_monoton {r a b : Nat} (h : a ≤ b) (hr : weinAbstandReicht r a = true) :
    weinAbstandReicht r b = true := by
  unfold weinAbstandReicht at *
  split at hr <;> split <;> simp_all <;> omega

/-- Ohne Grund nach § 3 (weder gleicher Eigentümer noch Bewilligung) bleibt eine unzulässige Pflanzung unzulässig. -/
theorem ausnahme_beide_nein : mitAusnahme nein nein .unzulaessig = .unzulaessig := by
  simp [mitAusnahme]

/-! ## Beispiele -/

theorem apfel_stark_300 : pflanzung ja .freistehend (.apfel .stark) 300 = .unzulaessig := by decide
theorem apfel_stark_grenze : pflanzung ja .freistehend (.apfel .stark) 400 = .zulaessig := by decide
theorem apfel_schwach_grenze : pflanzung ja .freistehend (.apfel .schwach) 150 = .zulaessig := by decide
theorem birne_samling_299 : pflanzung ja .freistehend (.birne .samling) 299 = .unzulaessig := by decide
theorem birne_andere_lesart : pflanzung ja .freistehend (.birne .stark) 150 = .zulaessig := by decide
theorem apfel_samling_offen : pflanzung ja .freistehend (.apfel .samling) 500 = .offen := by decide
theorem apfel_unbekannt_offen : pflanzung ja .freistehend (.apfel .unbekannt) 500 = .offen := by decide
theorem nicht_landw_nicht_geregelt : pflanzung nein .freistehend .nuesse 0 = .nichtGeregelt := by decide
theorem spalier_vorrang : pflanzung ja .spalier (.apfel .stark) 100 = .zulaessig := by decide
theorem hoehe_200 : abstandCm .freistehend (.sonstige 200) = .cm 100 := by decide
theorem hoehe_201 : abstandCm .freistehend (.sonstige 201) = .cm 150 := by decide
theorem hoehe_501 : abstandCm .freistehend (.sonstige 501) = .cm 300 := by decide

theorem wein_200_100 : weinAbstandReicht 200 100 = true := by decide
theorem wein_201_100 : weinAbstandReicht 201 100 = false := by decide
theorem wein_201_101 : weinAbstandReicht 201 101 = true := by decide
theorem wein_240_120 : weinAbstandReicht 240 120 = true := by decide
theorem wein_240_119 : weinAbstandReicht 240 119 = false := by decide

theorem zaun_49 : zaun ja ja 49 = .unzulaessig := by decide
theorem zaun_50 : zaun ja ja 50 = .zulaessig := by decide
theorem zaun_nicht_gruen : zaun nein ja 0 = .nichtGeregelt := by decide
theorem zaun_fahrweg_299 : zaunFahrweg ja ja ja 299 = .unzulaessig := by decide

theorem ausnahme_gleich : mitAusnahme ja nein .unzulaessig = .zulaessig := by decide
theorem ausnahme_offen : mitAusnahme offen nein .unzulaessig = .offen := by decide

theorem frist_innerhalb : kenntnisInFrist ⟨2026, 6, 1⟩ ⟨2027, 5, 31⟩ = ja := by decide
theorem frist_jahrestag : kenntnisInFrist ⟨2026, 6, 1⟩ ⟨2027, 6, 1⟩ = ja := by decide
theorem frist_nach : kenntnisInFrist ⟨2026, 6, 1⟩ ⟨2027, 6, 2⟩ = nein := by decide

/-- Strafbar erst ab dem Tag nach dem 14. Geburtstag; ohne Verstoß nie. -/
theorem strafbar_grenze :
    strafbar ⟨2013, 3, 10⟩ ⟨2027, 3, 10⟩ ja = nein ∧ strafbar ⟨2013, 3, 10⟩ ⟨2027, 3, 11⟩ ja = ja ∧
    strafbar ⟨2000, 1, 1⟩ ⟨2027, 3, 11⟩ nein = nein ∧ strafbar ⟨2000, 1, 1⟩ ⟨2027, 3, 11⟩ offen = offen := by
  decide

theorem bgld_strafrahmen_vorher : strafrahmenCent ⟨2001, 12, 31⟩ = none := by decide
theorem bgld_strafrahmen_nachher : strafrahmenCent ⟨2002, 1, 1⟩ = some 109000 := by decide
theorem pflanzung_am_1988 : pflanzungAm ⟨1988, 12, 31⟩ ja .freistehend .nuesse 0 = none := by decide
theorem alt_1988 : altAnlage ⟨1988, 12, 31⟩ = true := by decide
theorem alt_fassungBeginn : altAnlage fassungBeginn = false := by decide

example : bewilligungMoeglich ja ja ja = ja := by decide
example : bewilligungMoeglich ja nein ja = nein := by decide
example : fahrwegPflanzung ja .spalier (.apfel .stark) 150 = .zulaessig := by decide
example : fahrwegPflanzung ja .spalier (.apfel .stark) 149 = .unzulaessig := by decide

-- Ein Spalier ohne Obst am Fahrweg: Ob 1 m oder 1,5 m gilt, ist offen.
example : fahrwegPflanzung ja .spalier (.sonstige 200) 120 = .offen := by decide
example : ausgenommen nein nein ja = ja := by decide
example : ausgenommen nein nein nein = nein := by decide
example : anwendung ja .unzulaessig = .nichtGeregelt := by decide
example : anwendung offen .zulaessig = .offen := by decide
example : verstoss .unzulaessig = ja := by decide
example : verstoss .zulaessig = nein := by decide
example : verstossNachAusnahme ja .unzulaessig = nein := by decide
example : auftrag nein .unzulaessig ⟨2026, 6, 1⟩ ⟨2027, 1, 1⟩ = ja := by decide
example : auftrag nein .zulaessig ⟨2026, 6, 1⟩ ⟨2027, 1, 1⟩ = nein := by decide

end AustrianLawLean.BgldMindestabstaende
