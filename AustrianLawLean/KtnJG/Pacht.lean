import AustrianLawLean.Grundlagen.GrundverkehrFrist
import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.KtnJG.Jagdkarte

/-!
# Kärntner Jagdgesetz 2000: Jagdpachtvertrag, Pächter, Jägerzahl, Kündigung und Auflösung (§§ 16 bis 23)

Fassung (RIS, Gesetzesnummer 20000013, Stand 31. Dezember 2026): § 16 (LKT40012025, seit 1. März 2018), § 17 (LKT40004188,
seit 6. Mai 2000), § 18 (LKT40020188, seit 18. März 2025), § 19 (LKT40004190), § 20 (LKT40004191), § 21 (LKT40004192),
§ 22 (LKT40004193) (§§ 19 bis 22 seit 6. Mai 2000), § 23 (LKT40020189, seit 18. März 2025).

## Geltungsbeginn

Funktionen mit dem Rückgabetyp `Option` und einem Tag geben vor dem Beginn der modellierten Fassung `none`. Die §§ 17 und
19 bis 22 gelten unverändert seit 6. Mai 2000; Fristen mit einem Tag vor 2000 sind `offen`. Frühere Fassungen der §§ 16, 18
und 23 sind nicht modelliert.

## Lesarten und Annahmen

* **Drei volle Jahre (§ 18 Abs 1 lit b):** 36 Monate ununterbrochen; der letzte Tag der Jagdkarte zählt mit. Das Gesetz sagt
  ‚bereits … waren‘, daher zählt auch ein früherer Zeitraum. Gezählt wird nur, was vor dem Tag der Verpachtung abgelaufen ist;
  eine erst später endende Karte zählt nicht im Voraus.
* **Jagdkarten aus Österreich und aus EWR- oder EU-Staaten:** Lit b verbindet beide Zeiträume mit ‚oder die‘. Ob sie
  zusammengerechnet werden, lässt der Wortlaut offen; das Modell überlässt es der Eingabe `karteVon`/`karteBis`.
* **21. Lebensjahr:** mit Beginn des Geburtstags (§ 903 ABGB), Lesart.
* **Je 50 ha (§ 19 Abs 1):** angefangene 50 ha zählen nicht (abgerundet). Ein Gebiet unter 50 ha ergibt null Jäger.
* **Halbjährige Kündigungsfrist zum Jahresende:** Die Frist ist zurückberechnet. Fällt der 30. Juni auf einen Sonn- oder
  Feiertag, ist zwischen ihm und dem Werktag davor offen.
* **Anbringen und Fristen der Behörde:** nach `Grundlagen.GrundverkehrFrist`: § 33 Abs 2 AVG und Art 5 EuFrÜb, offen nur, wo
  beide auseinandergehen; Fristen, die das Frühjahr 2020 berühren, mit dem COVID-19-VwBG.
* **§ 17 Abs 1 Satz 2:** ‚mindestens zwölf Monate‘ misst die verbleibende Zeit vom ersten Tag der neuen Verpachtung bis zum
  Ablauf des letzten Tags der Pachtdauer.

## Rechtsprechung

* VwGH 26. 4. 2005, 2005/03/0113 (Rechtssatz X01): Die Jagdgesellschaft ist nur der Verein, an den verpachtet wird (eine
  juristische Person); dass Mitpächter zur ungeteilten Hand haften, macht eine Gesellschaft zwischen ihnen nicht rechtsfähig.

Zu den §§ 16 und 23 ist darüber hinaus nichts eingearbeitet.

## Nicht modelliert

* Die Muster-Pachtverträge (§ 16 Abs 5), der Inhalt der freiwilligen Regelungen.
* Ob der Bevollmächtigte oder die Vereinsmitglieder die Jagd ordnungsgemäß ausüben können (§ 18 Abs 1a): Wertung des Aufrufers.
* § 17 Abs 1 Fall der Neubildung nach § 12: derselbe Rest der Pachtdauer.
* Die Strafbarkeit verspäteter Vorlage (§ 98 Abs 1 Z 8).
* Die Übergangsregel zu § 101 Abs 9 des Kärntner Jagdgesetzes 1978: § 18 Abs 2 letzter Satz (Eignungsnachweis) gilt nicht für
  Personen ohne österreichische Staatsbürgerschaft, die beim Inkrafttreten jenes Gesetzes schon Pächter waren.

Keine Rechtsauskunft. Siehe README.

## Nicht modellierte Stellen

* @nicht-modelliert 20000013/p16/abs5: Verordnung über Vertragsmuster.
* @nicht-modelliert 20000013/p22/t1/satz6: Anzeige an Behörde und Jägerschaft ohne eigene Rechtsfolge.
-/

-- Modultabelle: §§ 16 bis 23 Kärntner Jagdgesetz 2000 (Jagdpacht) | `gemeindeklausel_nur_gemeinde`, `rest_unter_zwoelf_monaten`

namespace AustrianLawLean.KtnJG.Pacht

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (argKalender Regel Ende Fristfunktion)
open AustrianLawLean.Grundlagen.GrundverkehrFrist (antragsfrist behoerdenfrist)

/-- Beginn der Fassung der §§ 16 bis 22, die für Verträge modelliert ist (§ 16 seit 1. März 2018). -/
def inkrafttreten2018 : Datum := ⟨2018, 3, 1⟩

/-- Beginn der Fassung der §§ 18 und 23. -/
def inkrafttreten2025 : Datum := ⟨2025, 3, 18⟩

/-- Der frühere von zwei Tagen. -/
def frueher (a b : Datum) : Datum := if Datum.le a b then a else b

/-! ## Jagdpachtvertrag (§ 16) -/

/-- Die Angaben eines Pachtvertrags. -/
structure Vertrag where
  /-- Schriftform. -/
  schriftlich : Bool
  /-- Das Jagdausübungsrecht wird in seiner Gesamtheit verpachtet. -/
  gesamtesRecht : Bool
  /-- Name von Pächter und Verpächter. -/
  namen : Bool
  /-- Bezeichnung des Jagdgebiets. -/
  gebietBezeichnet : Bool
  /-- Größe des Jagdgebiets. -/
  groesse : Bool
  /-- Pachtdauer. -/
  dauer : Bool
  /-- Pachtzins. -/
  zins : Bool
  /-- Zeitpunkt, zu dem der Pachtzins erlegt wird. -/
  erlagZeitpunkt : Bool
  /-- Verpachtung einer Gemeindejagd. -/
  gemeindejagd : Bool
  /-- Verpflichtung, mindestens die Hälfte der jährlich ausgegebenen Jagderlaubnisscheine an Jäger der Gemeinde auszustellen. -/
  haelfteFuerEinheimische : Bool
  /-- Nach dem Muster eines Jagdpachtvertrags abgefasst. -/
  nachMuster : Wertung := .offen
  deriving DecidableEq, Repr

/-- § 16 Abs 1 und 2: Entspricht der Vertrag den Formvorschriften? Fehlt eine Pflichtangabe, ist das Ergebnis `nein`.
    @key 20000013/p16/abs1
    @key 20000013/p16/abs2 -/
def formEntspricht (v : Vertrag) : Wertung :=
  Wertung.und
    (Wertung.ofBool (v.schriftlich && v.gesamtesRecht && v.namen && v.gebietBezeichnet && v.groesse && v.dauer && v.zins &&
      v.erlagZeitpunkt && (!v.gemeindejagd || v.haelfteFuerEinheimische)))
    v.nachMuster

/-- Die Klausel für die einheimischen Jäger verlangt das Gesetz nur bei Gemeindejagden. -/
theorem gemeindeklausel_nur_gemeinde (v : Vertrag) (h : v.gemeindejagd = false) :
    formEntspricht v = formEntspricht { v with haelfteFuerEinheimische := true } := by
  simp [formEntspricht, h]

/-- § 16 Abs 3 Satz 3: Die Genehmigung ist zu erteilen, wenn der Vertrag entspricht und der Pächter die Eignung nach § 18 hat.
    @key 20000013/p16/abs3/satz3 -/
def genehmigungZuErteilen (form eignung : Wertung) : Wertung := Wertung.und form eignung

/-- § 16 Abs 4: Für Gemeindejagden gelten die Regeln des Abs 3 nur, soweit § 29 nichts anderes bestimmt. Nach § 29 Abs 1 legt der
    Bürgermeister den Vertrag nach der Versteigerung vor. Ob die Fristen des Abs 3 bei einer Gemeindejagd gelten, ist darum offen.
    @key 20000013/p16/abs4 -/
def beiGemeindejagdOffen (gemeindejagd : Bool) (w : Wertung) : Wertung :=
  if gemeindejagd then Wertung.und w .offen else w

/-- § 16 Abs 3 Satz 2: Der Pächter hat den Vertrag binnen acht Tagen nach dem Abschluss vorzulegen. `vorlage` ist der Tag des
    Einlangens. Bei Gemeindejagden immer `offen` (Abs 4): Nach § 29 Abs 1 legt nach einer Versteigerung der Bürgermeister
    ‚unverzüglich‘ vor, ob daneben die acht Tage gelten, ist offen.
    @key 20000013/p16/abs3/satz2 -/
def vorlageRechtzeitig (gemeindejagd : Bool) (abschluss vorlage : Datum) : Option Wertung :=
  if Datum.lt abschluss inkrafttreten2018 then none
  else some (if gemeindejagd then .offen else antragsfrist abschluss (Datum.plusTage abschluss 8) vorlage)

/-- Ob die Behörde bis zum Tag `tag` die Entscheidungsfrist ungenützt verstreichen ließ. `entschieden` ist der Tag der
    Entscheidung, falls eine erging; eine spätere Entscheidung beseitigt den Fristablauf nicht. -/
def behoerdeSaeumig (einlangen ende : Datum) (entschieden : Option Datum) (tag : Datum) : Wertung :=
  Wertung.nicht (behoerdenfrist einlangen ende (frueher (entschieden.getD tag) tag))

/-- § 16 Abs 3 letzter Satz: Gilt der Vertrag am Tag `tag` als genehmigt, weil die Behörde nicht innerhalb von zwei Monaten
    nach Einlangen des vollständigen Antrags entschieden hat? Gilt sinngemäß für die Unterverpachtung (§ 20). Bei
    Gemeindejagden höchstens `offen` (Abs 4).
    @key 20000013/p16/abs3/satz5 -/
def genehmigtDurchFristablauf (gemeindejagd : Bool) (einlangen : Datum) (entschieden : Option Datum) (tag : Datum) :
    Option Wertung :=
  if Datum.lt einlangen inkrafttreten2018 then none
  else some (beiGemeindejagdOffen gemeindejagd
    (behoerdeSaeumig einlangen (Datum.plusMonate einlangen 2) entschieden tag))

/-- § 16 Abs 3 vorletzter Satz: Die versagte Genehmigung macht das Rechtsgeschäft nichtig. Ohne Entscheidung sagt der Satz nichts.
    @key 20000013/p16/abs3/satz1
    @key 20000013/p16/abs3/satz4 -/
def nichtig (versagt : Bool) : Wertung := if versagt then .ja else .offen

/-! ## Pachtdauer (§ 17) -/

/-- § 17 Abs 1: Die Pachtdauer beträgt zehn Jahre. Der letzte Tag bei einem Beginn am `beginn`.
    @key 20000013/p17/abs1/satz1 -/
def pachtende (beginn : Datum) : Datum := Datum.vortag (Datum.plusJahre beginn 10)

/-- § 17 Abs 1 Satz 2: Darf nach vorzeitigem Ende für den Rest der Pachtdauer neu verpachtet werden? Ja nur, wenn vom Beginn
    der neuen Verpachtung bis zum Ablauf der Pachtdauer noch mindestens zwölf Monate liegen. Sonst erst nach Ablauf.
    @key 20000013/p17/abs1/satz2 -/
def restVerpachtbar (neuBeginn ende : Datum) : Bool := Datum.le (Datum.plusMonate neuBeginn 12) (Datum.folgetag ende)

/-- § 17 Abs 2: Das Pachtjahr dauert vom 1. Jänner bis 31. Dezember.
    @key 20000013/p17/abs2 -/
def pachtjahrEnde (jahr : Nat) : Datum := ⟨jahr, 12, 31⟩

/-- Weniger als zwölf Monate Rest sperren die Neuverpachtung, genau zwölf Monate nicht. -/
theorem rest_unter_zwoelf_monaten :
    restVerpachtbar ⟨2027, 1, 1⟩ ⟨2027, 12, 31⟩ = true ∧ restVerpachtbar ⟨2027, 1, 2⟩ ⟨2027, 12, 31⟩ = false := by decide +kernel

/-! ## Jagdpächter (§ 18) -/

/-- Eine natürliche Person, die pachten will. -/
structure Bewerber where
  /-- Geburtstag. -/
  geburt : Datum
  /-- Erster Tag, an dem die Person ununterbrochen eine gültige Jagdkarte (eines Bundeslandes oder eines EWR- oder EU-Staats)
      hatte. -/
  karteVon : Datum
  /-- Letzter Tag dieses ununterbrochenen Zeitraums. -/
  karteBis : Datum
  /-- Eine Jagdkarte wäre nach § 38 zu verweigern. -/
  karteZuVerweigern : Wertung := .offen
  /-- Österreichische Staatsbürgerschaft oder Staatsangehörigkeit eines EWR- oder EU-Staats. -/
  ewrOderOesterreich : Bool
  /-- Genehmigung der Landesregierung nach § 18 Abs 2. -/
  genehmigungLandesregierung : Bool
  /-- Von der Pachtung nach § 18 Abs 2 ausgeschlossen (§ 18 Abs 1 lit d). -/
  ausgeschlossen : Wertung := .offen
  /-- Der Hauptwohnsitz liegt so, dass die Person die Jagd selbst ordnungsgemäß ausüben kann (§ 18 Abs 1a, nur Gemeindejagd). -/
  wohnsitzErmoeglicht : Wertung := .offen
  /-- Nachweis der jagdlichen Eignung nach § 37 Abs 7 lit a oder c (nur Drittstaatsangehörige). -/
  eignungsnachweis : Wertung := .offen
  deriving DecidableEq, Repr

/-- § 18 Abs 1 lit a mit §§ 37 und 38: die Angabe „Jagdkarte zu verweigern“ aus den Tatsachen der Jagdkartenprüfung
(`Jagdkarte.jagdkarte`).
    @key 20000013/p18/abs1 -/
def bewerberMitKarte (b : Bewerber) (k : Jagdkarte.Bewerber) : Bewerber :=
  { b with karteZuVerweigern := Wertung.nicht (Jagdkarte.jagdkarte k) }

/-- § 18 Abs 1 lit b: Waren es mindestens drei volle Jahre ununterbrochen? -/
def dreiVolleJahre (von bis : Datum) : Bool := Datum.le (Datum.plusJahre von 3) (Datum.folgetag bis)

/-- § 18 Abs 1, 1a und 2: Hat die Person am Tag `tag` die Eignung nach § 18? Ein feststehender Mangel ergibt `nein`; die
    Eignung allein gibt keinen Anspruch auf die Pacht.
    @key 20000013/p18/abs1
    @key 20000013/p18/abs1a
    @key 20000013/p18/abs2 -/
def geeignet (tag : Datum) (gemeindejagd : Bool) (b : Bewerber) : Option Wertung :=
  if Datum.lt tag inkrafttreten2025 then none
  else some <|
    Wertung.und (Wertung.nicht b.karteZuVerweigern) <|
    Wertung.und (Wertung.ofBool (dreiVolleJahre b.karteVon (frueher b.karteBis (Datum.vortag tag)))) <|
    Wertung.und (Wertung.ofBool (Grundlagen.Datum.vollendetAmAnfang b.geburt tag 21)) <|
    Wertung.und (Wertung.nicht b.ausgeschlossen) <|
    Wertung.und (if gemeindejagd then b.wohnsitzErmoeglicht else .ja) <|
    if b.ewrOderOesterreich then .ja
    else Wertung.und (Wertung.ofBool b.genehmigungLandesregierung) b.eignungsnachweis

/-- § 18 Abs 5: Voraussetzungen der Mitpacht: Jede Person muss geeignet sein, die Zahl darf die zulässige Jägerzahl nicht übersteigen. Ohne
    Bewerber ist die Eingabe unmöglich.
    @key 20000013/p18/abs5/satz1
    @key 20000013/p18/abs5/satz2 -/
def mitpachtVoraussetzungen (tag : Datum) (gemeindejagd : Bool) (bs : List Bewerber) (hoechstzahl : Nat) : Option Wertung :=
  match bs with
  | [] => none
  | _ =>
    if Datum.lt tag inkrafttreten2025 then none
    else some (bs.foldl (fun w b => Wertung.und w ((geeignet tag gemeindejagd b).getD .offen))
      (Wertung.ofBool (decide (bs.length ≤ hoechstzahl))))

/-- § 18 Abs 3: Sind die Voraussetzungen erfüllt, ohne die an eine juristische Person nicht verpachtet werden darf, also wenn ihr Bevollmächtigter die Voraussetzungen des
    Abs 1 erfüllt und die Verpflichtungen für den Fall der Kündigung oder ihres Untergangs gesichert sind. Bei
    Hauptniederlassung außerhalb von EWR und EU gilt Abs 2 sinngemäß (`auslandErfuellt`). Bei einer Gemeindejagd muss außerdem
    der Hauptwohnsitz des Bevollmächtigten die persönliche Ausübung ermöglichen (§ 18 Abs 1a, `wohnsitzErmoeglicht`).
    @key 20000013/p18/abs3 -/
def juristischePersonVoraussetzungen (bevollmaechtigter : Wertung) (sichergestellt imEwr : Bool) (auslandErfuellt : Wertung)
    (gemeindejagd : Bool) (wohnsitzErmoeglicht : Wertung) : Wertung :=
  Wertung.und bevollmaechtigter <|
  Wertung.und (Wertung.ofBool sichergestellt) <|
  Wertung.und (if gemeindejagd then wohnsitzErmoeglicht else .ja) (if imEwr then .ja else auslandErfuellt)

/-- § 18 Abs 4: Sind die Voraussetzungen erfüllt, ohne die an einen Verein nicht verpachtet werden darf, also wenn die Pachtung sein satzungsgemäßer Zweck ist und die Verpflichtungen gesichert sind
    (lit a), Bevollmächtigter (lit b) und Jagdleiter (lit c) die Voraussetzungen des Abs 1 erfüllen, die Ausübung unter
    einheitlicher Leitung gewährleistet ist und die Zahl der Mitglieder mit Jagdkarte § 19 entspricht (lit d). Bei einer
    Gemeindejagd muss außerdem der Hauptwohnsitz der überwiegenden Zahl der Mitglieder die persönliche Ausübung ermöglichen
    (§ 18 Abs 1a, `wohnsitzMitglieder`).
    @key 20000013/p18/abs4 -/
def jagdgesellschaftVoraussetzungen (zweckPacht sichergestellt einheitlicheLeitung : Bool) (bevollmaechtigter jagdleiter : Wertung)
    (mitgliederMitKarte hoechstzahl : Nat) (gemeindejagd : Bool) (wohnsitzMitglieder : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool (zweckPacht && sichergestellt && einheitlicheLeitung &&
    decide (mitgliederMitKarte ≤ hoechstzahl))) <|
  Wertung.und (if gemeindejagd then wohnsitzMitglieder else .ja) (Wertung.und bevollmaechtigter jagdleiter)

/-- § 18 Abs 6: Gemeinden sind von der Pachtung ausgeschlossen; eine Pachtung im Sinne des § 10 (Anschluss von Flächen) bleibt
    unberührt.
    @key 20000013/p18/abs6 -/
def gemeindeDarfPachten (anschlussNach10 : Bool) : Wertung := if anschlussNach10 then .offen else .nein

/-- § 18 Abs 5 Satz 3: Mitpächter haften für die Verbindlichkeiten zur ungeteilten Hand.
    @key 20000013/p18/abs5/satz3 -/
def haftungZurUngeteiltenHand (mitpaechter : Nat) : Bool := decide (2 ≤ mitpaechter)

/-! ## Zahl der Jäger (§ 19) -/

/-- § 19 Abs 1: Fläche je ständigem Jäger in Quadratmetern: 50 ha, bei überwiegendem Bestand von Rot- oder Gamswild 100 ha. -/
def flaecheJeJaeger (rotOderGams : Bool) : Nat := if rotOderGams then 1000000 else 500000

/-- § 19 Abs 1 und 2: Höchstzahl der ständigen Jäger auf `flaeche` Quadratmetern (bei aneinandergrenzenden Gebieten desselben
    Berechtigten die Summe). Ist offen, ob Rot- oder Gamswild überwiegt und hängt die Zahl daran, ist das Ergebnis `none`.
    @key 20000013/p19/abs1
    @key 20000013/p19/abs2 -/
def hoechstzahl (flaeche : Nat) (rotOderGams : Wertung) : Option Nat :=
  match rotOderGams with
  | .ja => some (flaeche / flaecheJeJaeger true)
  | .nein => some (flaeche / flaecheJeJaeger false)
  | .offen => if flaeche / flaecheJeJaeger true = flaeche / flaecheJeJaeger false then some (flaeche / flaecheJeJaeger true) else none

/-- § 19 Abs 3: Zahl der Jagdschutzorgane, die auf die Höchstzahl nicht angerechnet werden: je angefangene 1500 ha eines.
    @key 20000013/p19/abs3 -/
def nichtAngerechnet (flaeche organe : Nat) : Nat := min organe ((flaeche + 14999999) / 15000000)

/-- § 19 Abs 1 und 3 für **ein** Jagdgebiet: Wie viele Personen (Jäger einschließlich Jagdschutzorgane) dürfen die Jagd ständig
    ausüben? Bei zusammengerechneten Gebieten (Abs 2) zählen die Organe je Gebiet. -/
def hoechstzahlMitOrganen (flaeche : Nat) (rotOderGams : Wertung) (organe : Nat) : Option Nat :=
  (hoechstzahl flaeche rotOderGams).map (· + nichtAngerechnet flaeche organe)

/-- Ein Hektar über 50 ha zählt noch nicht, erst der hundertste ha ergibt den zweiten Jäger. -/
theorem je_fuenfzig_hektar :
    hoechstzahl 999999 .nein = some 1 ∧ hoechstzahl 1000000 .nein = some 2 ∧ hoechstzahl 1999999 .ja = some 1 ∧
    hoechstzahl 2000000 .ja = some 2 ∧ hoechstzahl 499999 .nein = some 0 := by decide

/-- Mehr Fläche erlaubt nie weniger Jäger, wenn der Wildbestand feststeht. -/
theorem ktnjg_hoechstzahl_monoton {a b m n : Nat} (h : a ≤ b) (rot : Bool) (hm : hoechstzahl a (.ofBool rot) = some m)
    (hn : hoechstzahl b (.ofBool rot) = some n) : m ≤ n := by
  cases rot <;> simp [hoechstzahl, Wertung.ofBool] at hm hn <;> subst m n <;> exact Nat.div_le_div_right h

/-! ## Unterverpachtung und Pachtzins (§§ 20 und 21) -/

/-- § 20: Die Bewilligung ist zu erteilen, wenn die Unterverpachtung im Vertrag vorgesehen ist, die Unterpächter geeignet sind,
    die Grundsätze des Jagdbetriebs nicht widersprechen und die Zahl passt.
    @key 20000013/p20 -/
def unterverpachtungZuBewilligen (imVertrag : Bool) (eignung ordentlich : Wertung) (zahl hoechstzahl : Nat) : Wertung :=
  Wertung.und (Wertung.ofBool imVertrag) <|
  Wertung.und eignung <|
  Wertung.und ordentlich (Wertung.ofBool (decide (zahl ≤ hoechstzahl)))

/-- § 20 Satz 1: Ohne Bewilligung ist die Unterverpachtung nicht zulässig; mit Bewilligung steht dieser Satz nicht entgegen. -/
def unterverpachtungZulaessigNachSatz1 (bewilligt : Bool) : Wertung := if bewilligt then .offen else .nein

/-- § 21: Ändert sich die Fläche, ändert sich der Pachtzins im selben Verhältnis (in Cent). `none`, wenn sich keine ganzen Cent
    ergeben (das Gesetz sagt nichts zum Runden) oder die alte Fläche null ist.
    @key 20000013/p21 -/
def neuerPachtzins (alt flaecheAlt flaecheNeu : Nat) : Option Nat :=
  if flaecheAlt = 0 then none
  else if alt * flaecheNeu % flaecheAlt = 0 then some (alt * flaecheNeu / flaecheAlt)
  else none

/-- Gleiche Fläche, gleicher Zins. -/
theorem pachtzins_unveraendert (z f : Nat) (hf : f ≠ 0) : neuerPachtzins z f f = some z := by
  have h : 0 < f := Nat.pos_of_ne_zero hf
  simp [neuerPachtzins, hf, Nat.mul_mod_left, Nat.mul_div_cancel z h]

/-! ## Halbjährige Kündigung zum Jahresende (§§ 22 und 23) -/

/-- Ist eine Kündigung, die am `zugang` zugeht, für das Ende des Pachtjahres `jahr` rechtzeitig (halbjährige Frist)? Die Frist
    ist zurückberechnet: bis 30. Juni `ja`; fällt er auf einen Sonn- oder Feiertag, ist nach dem Werktag davor `offen`. -/
def kuendigungRechtzeitig (jahr : Nat) (zugang : Datum) : Wertung :=
  if jahr < 2000 then .offen else
  (Fristfunktion.rueckwaerts.ende (argKalender .offen) (Datum.toTag ⟨jahr, 6, 30⟩)).rechtzeitig zugang.toTag

/-- § 22 Satz 1: Nach dem Tod des Pächters können Rechtsnachfolger oder Verpächter für das Ende des Pachtjahres mit halbjähriger
    Frist kündigen.
    @key 20000013/p22/t1/satz1 -/
def todKuendigungRechtzeitig (jahr : Nat) (zugang : Datum) : Wertung := kuendigungRechtzeitig jahr zugang

/-- § 22 Satz 2: Ist der Vertrag am Tag `tag` erloschen, weil keiner der Rechtsnachfolger als Pächter geeignet ist? Er erlischt
    mit Ende des Jahres des Erbfalls. Andere Beendigungen (Satz 1) sind hier nicht erfasst.
    @key 20000013/p22/t1/satz2 -/
def erloschenNachTod (erbfall tag : Datum) (keinerGeeignet : Wertung) : Wertung :=
  Wertung.und keinerGeeignet (Wertung.ofBool (Datum.lt (pachtjahrEnde erbfall.jahr) tag))

/-- § 22 Sätze 3 und 4: Muss die Behörde auf Kosten der Rechtsnachfolger einen Jagdverwalter bestellen? Nur wenn keiner
    geeignet ist und sie es unterlassen.
    @key 20000013/p22/t1/satz3
    @key 20000013/p22/t1/satz4 -/
def behoerdeBestelltAufKosten (keinerGeeignet : Wertung) (selbstBestellt : Bool) : Wertung :=
  Wertung.und keinerGeeignet (Wertung.ofBool (!selbstBestellt))

/-- § 22 Satz 5: Beim Tod eines Mitpächters können die überlebenden Mitpächter nur mit Zustimmung des Verpächters fortsetzen.
    @key 20000013/p22/t1/satz5 -/
def fortsetzungNachTod (mitpachtverhaeltnis zustimmungVerpaechter : Bool) : Wertung :=
  if !mitpachtverhaeltnis then .nein else if zustimmungVerpaechter then .ja else .nein

/-! ## Auflösung durch die Behörde (§ 23 Abs 1 bis 3) -/

/-- Die Gründe des § 23 Abs 1. -/
structure Aufloesung where
  /-- Z 1: Das Jagdgebiet ist kein selbständiges mehr, weil Flächen ihre jagdliche Nutzbarkeit verlieren. -/
  gebietVerliertSelbststaendigkeit : Wertung := .offen
  /-- Z 2 lit a: Der Pächter hat die Fähigkeit zur Erlangung einer Jagdkarte verloren. -/
  kartenfaehigkeitVerloren : Wertung := .offen
  /-- Z 2 lit a: Tag, an dem er nach Ablauf des Jagdjahres eine neue Jagdkarte gelöst hat. -/
  neueKarte : Option Datum
  /-- Z 2 lit a: Ohne Verschulden durch ein unvorhergesehenes oder unabwendbares Ereignis gehindert. -/
  ohneVerschuldenGehindert : Wertung := .offen
  /-- Z 2 lit b: Fähigkeit zur Jagdpachtung (§ 18) verloren. -/
  pachtfaehigkeitVerloren : Wertung := .offen
  /-- Z 2 lit c: Kaution oder Ergänzung trotz zweimaliger Aufforderung nicht oder nicht vollständig erlegt. -/
  kautionNichtErlegt : Bool
  /-- Z 2 lit d: Vorschriften über die Jagdschutzorgane trotz Aufforderung nicht befolgt. -/
  jagdschutzNichtBefolgt : Wertung := .offen
  /-- Z 2 lit e: Wiederholt eine sonstige Übertretung dieses Gesetzes. -/
  wiederholteUebertretung : Wertung := .offen
  /-- Z 2 lit f: Abschussplan der abgelaufenen Periode nicht bloß geringfügig nicht erfüllt, eigenmächtig überschritten oder
      Raubwild nicht kurzgehalten. -/
  abschussplanVerletzt : Wertung := .offen
  /-- Z 2 lit g: Wiederholt gegen die Vorschriften über Jagderlaubnisscheine an Jäger der Gemeinde verstoßen. -/
  erlaubnisscheinVerstoss : Wertung := .offen
  deriving DecidableEq, Repr

/-- § 23 Abs 1 Z 2 lit a: Ist die neue Karte nicht innerhalb von drei Monaten nach Ablauf des Jagdjahres `jahr` (31. Dezember,
    § 36 Abs 6) gelöst, ohne dass ein unabwendbares Ereignis die Person hinderte? `heute` ist der Tag der Beurteilung. -/
def karteNichtGeloest (jahr : Nat) (heute : Datum) (a : Aufloesung) : Wertung :=
  if jahr < 2000 then .offen else
  let frist : Datum := ⟨jahr + 1, 3, 31⟩
  let innerhalb : Wertung :=
    (Ende.aus frist.toTag (Regel.zivilrecht.ende (argKalender .offen) frist.toTag).spaet).rechtzeitig (a.neueKarte.getD heute).toTag
  Wertung.und (Wertung.nicht innerhalb) (Wertung.nicht a.ohneVerschuldenGehindert)

/-- § 23 Abs 1: Muss die Behörde den Jagdpachtvertrag auflösen? Jeder Grund allein genügt. `jahr` ist das abgelaufene Jagdjahr
    für lit a. `none` vor dem 18. März 2025.
    @key 20000013/p23/abs1 -/
def mussAufloesen (heute : Datum) (jahr : Nat) (a : Aufloesung) : Option Wertung :=
  if Datum.lt heute inkrafttreten2025 then none
  else some <|
    Wertung.oder a.gebietVerliertSelbststaendigkeit <|
    Wertung.oder a.kartenfaehigkeitVerloren <|
    Wertung.oder (karteNichtGeloest jahr heute a) <|
    Wertung.oder a.pachtfaehigkeitVerloren <|
    Wertung.oder (Wertung.ofBool a.kautionNichtErlegt) <|
    Wertung.oder a.jagdschutzNichtBefolgt <|
    Wertung.oder a.wiederholteUebertretung <|
    Wertung.oder a.abschussplanVerletzt a.erlaubnisscheinVerstoss

/-- § 23 Abs 2 und Abs 4 letzter Satz: Trägt der Pächter die Kosten der neuerlichen Verpachtung? Ja, wenn er die Auflösung
    verschuldet hat oder der Verpächter nach Abs 4 gekündigt hat. Sonst sagen die Sätze nichts.
    @key 20000013/p23/abs2
    @key 20000013/p23/abs4 -/
def paechterTraegtNeuverpachtung (aufgeloestNachAbs1 : Bool) (verschuldet : Wertung) (gekuendigtNachAbs4 : Bool) : Wertung :=
  Wertung.oder (Wertung.ofBool gekuendigtNachAbs4)
    (if aufgeloestNachAbs1 && verschuldet == .ja then .ja else .offen)

/-- § 23 Abs 3: Trifft der Grund nicht für alle Mitpächter zu, können die übrigen mit Zustimmung des Verpächters fortsetzen.
    Trifft er auf keinen zu (`betroffen = 0`), gibt es keine Auflösung nach Abs 1 und der Absatz sagt nichts (`offen`).
    @key 20000013/p23/abs3 -/
def fortsetzungDerUebrigen (mitpaechter betroffen : Nat) (zustimmung : Bool) : Wertung :=
  if mitpaechter < 2 ∨ mitpaechter ≤ betroffen then .nein
  else if betroffen = 0 then .offen
  else Wertung.ofBool zustimmung

/-! ## Kündigung (§ 23 Abs 4 bis 7) -/

/-- § 23 Abs 4: Grund des Verpächters. `mahnungen` zählt die schriftlichen Mahnungen. `rueckstandSeit` ist der Tag, an dem der Pachtzins oder der rechtskräftig festgestellte
    Wildschaden fällig war und noch offen ist. Länger als drei Monate im Verzug: erst nach dem Tag der dritten Monatsfolge.
    Bei einer Gemeindejagd ist zuvor der Jagdverwaltungsbeirat zu hören.
    @key 20000013/p23/abs4 -/
def verpaechterDarfKuendigen (heute : Datum) (schriftlicheMahnungen : Nat) (rueckstandSeit : Option Datum) (hinweisUndVerstoss : Wertung)
    (gemeindejagd beiratGehoert : Bool) : Option Wertung :=
  if Datum.lt heute inkrafttreten2025 then none
  else
    let verzug : Bool :=
      match rueckstandSeit with
      | some f => decide (2 ≤ schriftlicheMahnungen) && Datum.lt (Datum.plusMonate f 3) heute
      | none => false
    some <| Wertung.und (Wertung.oder (Wertung.ofBool verzug) hinweisUndVerstoss)
      (Wertung.ofBool (!gemeindejagd || beiratGehoert))

/-- § 23 Abs 5: Der Pächter darf kündigen, wenn er nachweist, dass er wegen Gebrechen die Jagd nicht mehr ausüben kann oder
    wirtschaftliche Gründe das Pachtverhältnis unzumutbar machen.
    @key 20000013/p23/abs5 -/
def paechterDarfKuendigen (gebrechen wirtschaftlich : Wertung) : Wertung := Wertung.oder gebrechen wirtschaftlich

/-- § 23 Abs 6: Hat sich das Jagdgebiet um mehr als ein Fünftel vergrößert oder verkleinert, darf der Pächter kündigen, wenn der
    Vertrag nichts Gegenteiliges bestimmt. Genau ein Fünftel genügt nicht. Sagt der Vertrag etwas anderes, sagt dieser Absatz
    nichts.
    @key 20000013/p23/abs6 -/
def kuendigungWegenFlaeche (alt neu : Nat) (vertragAnders : Bool) : Wertung :=
  if vertragAnders then .offen
  else Wertung.ofBool (decide (alt < 5 * (neu - alt)) || decide (alt < 5 * (alt - neu)))

/-- Genau ein Fünftel reicht nicht, ein Quadratmeter mehr reicht. -/
theorem ein_fuenftel_genau :
    kuendigungWegenFlaeche 1000000 1200000 false = .nein ∧ kuendigungWegenFlaeche 1000000 1200001 false = .ja ∧
    kuendigungWegenFlaeche 1000000 800000 false = .nein ∧ kuendigungWegenFlaeche 1000000 799999 false = .ja := by decide

/-- § 23 Abs 7: Einvernehmlich darf zum Ende des Pachtjahres im letzten Jahr der Abschussplanperiode aufgelöst werden.
    @key 20000013/p23/abs7 -/
def einvernehmlichAufloesbar (beide letztesJahrDerPeriode : Bool) : Wertung :=
  if beide && letztesJahrDerPeriode then .ja else .offen

/-! ## Beispiele -/

/-- Ein vollständiger Vertrag über eine Gemeindejagd. -/
def musterVertrag : Vertrag :=
  { schriftlich := true, gesamtesRecht := true, namen := true, gebietBezeichnet := true, groesse := true, dauer := true,
    zins := true, erlagZeitpunkt := true, gemeindejagd := true, haelfteFuerEinheimische := true, nachMuster := .ja }

example : formEntspricht musterVertrag = .ja := by decide
example : formEntspricht { musterVertrag with schriftlich := false } = .nein := by decide
example : formEntspricht { musterVertrag with haelfteFuerEinheimische := false } = .nein := by decide
example : formEntspricht { musterVertrag with nachMuster := .offen } = .offen := by decide
example : formEntspricht { musterVertrag with gemeindejagd := false, haelfteFuerEinheimische := false } = .ja :=
  (gemeindeklausel_nur_gemeinde { musterVertrag with gemeindejagd := false, haelfteFuerEinheimische := false } rfl).trans (by decide)
example : genehmigungZuErteilen .ja .ja = .ja ∧ genehmigungZuErteilen .nein .offen = .nein ∧
    genehmigungZuErteilen .offen .nein = .nein := by decide

example : vorlageRechtzeitig false ⟨2027, 3, 1⟩ ⟨2027, 3, 9⟩ = some .ja ∧
    vorlageRechtzeitig false ⟨2027, 3, 1⟩ ⟨2027, 3, 10⟩ = some .nein ∧
    vorlageRechtzeitig true ⟨2027, 3, 1⟩ ⟨2027, 3, 9⟩ = some .offen ∧
    vorlageRechtzeitig true ⟨2027, 3, 1⟩ ⟨2027, 3, 10⟩ = some .offen ∧
    vorlageRechtzeitig false ⟨2018, 3, 1⟩ ⟨2018, 3, 9⟩ = some .ja ∧
    vorlageRechtzeitig false ⟨2018, 2, 28⟩ ⟨2018, 3, 1⟩ = none := by decide +kernel
example : genehmigtDurchFristablauf false ⟨2027, 3, 1⟩ none ⟨2027, 5, 1⟩ = some .nein ∧
    genehmigtDurchFristablauf false ⟨2027, 3, 1⟩ none ⟨2027, 5, 3⟩ = some .offen ∧
    genehmigtDurchFristablauf false ⟨2027, 3, 1⟩ none ⟨2027, 5, 4⟩ = some .ja ∧
    genehmigtDurchFristablauf false ⟨2027, 3, 1⟩ (some ⟨2027, 4, 1⟩) ⟨2027, 6, 1⟩ = some .nein ∧
    genehmigtDurchFristablauf false ⟨2027, 3, 1⟩ (some ⟨2027, 5, 10⟩) ⟨2027, 6, 1⟩ = some .ja ∧
    genehmigtDurchFristablauf true ⟨2027, 3, 1⟩ none ⟨2027, 5, 4⟩ = some .offen ∧
    genehmigtDurchFristablauf true ⟨2027, 3, 1⟩ none ⟨2027, 5, 1⟩ = some .nein ∧
    genehmigtDurchFristablauf false ⟨2018, 3, 1⟩ none ⟨2018, 6, 1⟩ = some .ja ∧
    genehmigtDurchFristablauf false ⟨2018, 2, 28⟩ none ⟨2027, 1, 1⟩ = none := by decide +kernel
example : nichtig true = .ja ∧ nichtig false = .offen := by decide

example : pachtende ⟨2027, 1, 1⟩ = ⟨2036, 12, 31⟩ := by decide +kernel
example : restVerpachtbar ⟨2027, 1, 1⟩ ⟨2030, 12, 31⟩ = true := by decide +kernel

/-- Österreicherin, 1990 geboren, seit 2024 eine Jagdkarte. -/
def musterBewerber : Bewerber :=
  { geburt := ⟨1990, 5, 1⟩, karteVon := ⟨2024, 1, 1⟩, karteBis := ⟨2026, 12, 31⟩, karteZuVerweigern := .nein,
    ewrOderOesterreich := true, genehmigungLandesregierung := false, ausgeschlossen := .nein, wohnsitzErmoeglicht := .ja,
    eignungsnachweis := .nein }

example : geeignet ⟨2027, 1, 10⟩ true musterBewerber = some .ja := by decide +kernel
example : geeignet ⟨2027, 1, 10⟩ true { musterBewerber with karteBis := ⟨2026, 12, 30⟩ } = some .nein := by decide +kernel
/- Die künftige Gültigkeit zählt nicht: Am 1. Jänner 2027 sind die drei Jahre voll, am 31. Dezember 2026 noch nicht. -/
example : geeignet ⟨2027, 1, 1⟩ false { musterBewerber with karteBis := ⟨2027, 12, 31⟩ } = some .ja ∧
    geeignet ⟨2026, 12, 31⟩ false { musterBewerber with karteBis := ⟨2027, 12, 31⟩ } = some .nein := by decide +kernel
example : geeignet ⟨2027, 1, 10⟩ true { musterBewerber with wohnsitzErmoeglicht := .nein } = some .nein ∧
    geeignet ⟨2027, 1, 10⟩ false { musterBewerber with wohnsitzErmoeglicht := .nein } = some .ja := by decide +kernel
example : geeignet ⟨2027, 1, 10⟩ false { musterBewerber with geburt := ⟨2006, 1, 11⟩ } = some .nein ∧
    geeignet ⟨2027, 1, 10⟩ false { musterBewerber with geburt := ⟨2006, 1, 10⟩ } = some .ja := by decide +kernel
example : geeignet ⟨2027, 1, 10⟩ false { musterBewerber with ewrOderOesterreich := false } = some .nein ∧
    geeignet ⟨2027, 1, 10⟩ false
      { musterBewerber with ewrOderOesterreich := false, genehmigungLandesregierung := true, eignungsnachweis := .ja } = some .ja := by
  decide +kernel
example : geeignet ⟨2025, 3, 17⟩ false musterBewerber = none := by decide
example : mitpachtVoraussetzungen ⟨2027, 1, 10⟩ false [musterBewerber, musterBewerber] 2 = some .ja ∧
    mitpachtVoraussetzungen ⟨2027, 1, 10⟩ false [musterBewerber, musterBewerber] 1 = some .nein ∧
    mitpachtVoraussetzungen ⟨2027, 1, 10⟩ false [] 5 = none := by decide +kernel
example : geeignet ⟨2025, 3, 18⟩ false { musterBewerber with karteVon := ⟨2020, 1, 1⟩ } = some .ja ∧
    mitpachtVoraussetzungen ⟨2025, 3, 18⟩ false [{ musterBewerber with karteVon := ⟨2020, 1, 1⟩ }] 1 = some .ja ∧
    mitpachtVoraussetzungen ⟨2025, 3, 17⟩ false [musterBewerber] 1 = none := by decide +kernel
example : geeignet ⟨2027, 1, 10⟩ false
      { musterBewerber with ewrOderOesterreich := false, genehmigungLandesregierung := true, eignungsnachweis := .nein } = some .nein ∧
    geeignet ⟨2027, 1, 10⟩ false
      { musterBewerber with ewrOderOesterreich := false, genehmigungLandesregierung := false, eignungsnachweis := .ja } = some .nein := by
  decide +kernel
example : mitpachtVoraussetzungen ⟨2027, 1, 10⟩ true [{ musterBewerber with wohnsitzErmoeglicht := .nein }] 1 = some .nein := by
  decide +kernel
example : juristischePersonVoraussetzungen .ja true true .offen false .nein = .ja ∧
    juristischePersonVoraussetzungen .ja false true .ja false .ja = .nein ∧ juristischePersonVoraussetzungen .nein true true .ja false .ja = .nein ∧
    juristischePersonVoraussetzungen .ja true false .offen false .ja = .offen ∧ juristischePersonVoraussetzungen .ja true true .ja true .nein = .nein ∧
    juristischePersonVoraussetzungen .ja true true .ja true .offen = .offen ∧ juristischePersonVoraussetzungen .ja true true .ja true .ja = .ja := by
  decide
example : jagdgesellschaftVoraussetzungen true true true .ja .ja 3 3 false .nein = .ja ∧
    jagdgesellschaftVoraussetzungen true true true .ja .ja 4 3 false .ja = .nein ∧
    jagdgesellschaftVoraussetzungen false true true .ja .ja 3 3 false .ja = .nein ∧
    jagdgesellschaftVoraussetzungen true false true .ja .ja 3 3 false .ja = .nein ∧
    jagdgesellschaftVoraussetzungen true true false .ja .ja 3 3 false .ja = .nein ∧
    jagdgesellschaftVoraussetzungen true true true .nein .ja 3 3 false .ja = .nein ∧
    jagdgesellschaftVoraussetzungen true true true .ja .offen 3 3 false .ja = .offen ∧
    jagdgesellschaftVoraussetzungen true true true .ja .ja 3 3 true .nein = .nein ∧
    jagdgesellschaftVoraussetzungen true true true .ja .ja 3 3 true .ja = .ja := by decide
example : gemeindeDarfPachten true = .offen ∧ gemeindeDarfPachten false = .nein ∧ haftungZurUngeteiltenHand 2 = true ∧ haftungZurUngeteiltenHand 1 = false := by decide

example : hoechstzahl 3000000 .nein = some 6 ∧ hoechstzahl 3000000 .offen = none ∧ hoechstzahl 400000 .offen = some 0 := by decide
example : nichtAngerechnet 15000000 3 = 1 ∧ nichtAngerechnet 15000001 3 = 2 ∧ hoechstzahlMitOrganen 3000000 .nein 2 = some 7 ∧
    hoechstzahlMitOrganen 20000000 .nein 3 = some 42 := by
  decide
example : (6 : Nat) ≤ 8 :=
  ktnjg_hoechstzahl_monoton (a := 3000000) (b := 4000000) (by decide) false (by decide) (by decide)

example : unterverpachtungZuBewilligen true .ja .ja 2 3 = .ja ∧ unterverpachtungZuBewilligen false .ja .ja 2 3 = .nein ∧
    unterverpachtungZuBewilligen true .ja .ja 4 3 = .nein ∧ unterverpachtungZulaessigNachSatz1 false = .nein ∧ unterverpachtungZulaessigNachSatz1 true = .offen ∧
    unterverpachtungZuBewilligen true .ja .ja 3 3 = .ja := by decide
example : neuerPachtzins 500000 100 120 = some 600000 ∧ neuerPachtzins 100 3 1 = none ∧ neuerPachtzins 100 0 1 = none := by decide
example : neuerPachtzins 500000 100 100 = some 500000 := pachtzins_unveraendert 500000 100 (by decide)

/- Der 30. Juni 2027 ist ein Mittwoch, der 30. Juni 2030 ein Sonntag. -/
example : kuendigungRechtzeitig 2027 ⟨2027, 6, 30⟩ = .ja ∧ kuendigungRechtzeitig 2027 ⟨2027, 7, 1⟩ = .nein := by decide +kernel
example : kuendigungRechtzeitig 2030 ⟨2030, 6, 29⟩ = .ja ∧ kuendigungRechtzeitig 2030 ⟨2030, 6, 30⟩ = .offen ∧
    kuendigungRechtzeitig 2030 ⟨2030, 7, 1⟩ = .nein := by decide +kernel
example : todKuendigungRechtzeitig 2027 ⟨2027, 4, 1⟩ = .ja ∧ erloschenNachTod ⟨2027, 4, 1⟩ ⟨2028, 1, 1⟩ .ja = .ja ∧
    erloschenNachTod ⟨2027, 4, 1⟩ ⟨2027, 12, 31⟩ .ja = .nein ∧ erloschenNachTod ⟨2027, 4, 1⟩ ⟨2028, 1, 1⟩ .offen = .offen := by
  decide +kernel
example : behoerdeBestelltAufKosten .ja false = .ja ∧ behoerdeBestelltAufKosten .ja true = .nein ∧
    behoerdeBestelltAufKosten .nein false = .nein ∧ fortsetzungNachTod true true = .ja ∧ fortsetzungNachTod true false = .nein ∧
    fortsetzungNachTod false true = .nein := by decide

/-- Kein Auflösungsgrund steht fest und keiner ist offen. -/
def musterKeinGrund : Aufloesung :=
  { gebietVerliertSelbststaendigkeit := .nein, kartenfaehigkeitVerloren := .nein, neueKarte := some ⟨2027, 3, 1⟩,
    ohneVerschuldenGehindert := .nein, pachtfaehigkeitVerloren := .nein, kautionNichtErlegt := false,
    jagdschutzNichtBefolgt := .nein, wiederholteUebertretung := .nein, abschussplanVerletzt := .nein,
    erlaubnisscheinVerstoss := .nein }

example : mussAufloesen ⟨2027, 6, 1⟩ 2026 musterKeinGrund = some .nein := by decide +kernel
example : mussAufloesen ⟨2027, 6, 1⟩ 2026 { musterKeinGrund with neueKarte := some ⟨2027, 4, 1⟩ } = some .ja := by decide +kernel
example : mussAufloesen ⟨2027, 6, 1⟩ 2026 { musterKeinGrund with neueKarte := none } = some .ja ∧
    mussAufloesen ⟨2027, 2, 1⟩ 2026 { musterKeinGrund with neueKarte := none } = some .nein := by decide +kernel
example : mussAufloesen ⟨2027, 6, 1⟩ 2026 { musterKeinGrund with kautionNichtErlegt := true } = some .ja := by decide +kernel
example : mussAufloesen ⟨2025, 3, 17⟩ 2024 musterKeinGrund = none := by decide
example : mussAufloesen ⟨2025, 3, 18⟩ 2024 { musterKeinGrund with neueKarte := some ⟨2025, 1, 10⟩ } = some .nein := by decide +kernel
example : mussAufloesen ⟨2027, 6, 1⟩ 2026 { musterKeinGrund with neueKarte := some ⟨2027, 3, 31⟩ } = some .nein := by decide +kernel
/- Jeder Grund genügt allein. -/
example : (([{ musterKeinGrund with gebietVerliertSelbststaendigkeit := .ja }, { musterKeinGrund with kartenfaehigkeitVerloren := .ja },
      { musterKeinGrund with pachtfaehigkeitVerloren := .ja }, { musterKeinGrund with jagdschutzNichtBefolgt := .ja },
      { musterKeinGrund with wiederholteUebertretung := .ja }, { musterKeinGrund with abschussplanVerletzt := .ja },
      { musterKeinGrund with erlaubnisscheinVerstoss := .ja }]).all
    fun a => mussAufloesen ⟨2027, 6, 1⟩ 2026 a == some .ja) = true := by decide +kernel
example : paechterTraegtNeuverpachtung true .ja false = .ja ∧ paechterTraegtNeuverpachtung true .nein false = .offen ∧
    paechterTraegtNeuverpachtung false .ja false = .offen ∧ paechterTraegtNeuverpachtung false .nein true = .ja ∧
    fortsetzungDerUebrigen 3 1 true = .ja ∧ fortsetzungDerUebrigen 2 2 true = .nein := by decide

example : verpaechterDarfKuendigen ⟨2027, 6, 2⟩ 2 (some ⟨2027, 3, 1⟩) .nein false false = some .ja ∧
    verpaechterDarfKuendigen ⟨2027, 6, 1⟩ 2 (some ⟨2027, 3, 1⟩) .nein false false = some .nein ∧
    verpaechterDarfKuendigen ⟨2027, 6, 2⟩ 1 (some ⟨2027, 3, 1⟩) .nein false false = some .nein ∧
    verpaechterDarfKuendigen ⟨2027, 6, 2⟩ 2 (some ⟨2027, 3, 1⟩) .nein true false = some .nein ∧
    verpaechterDarfKuendigen ⟨2025, 3, 17⟩ 2 none .ja false false = none := by decide +kernel
example : paechterDarfKuendigen .nein .ja = .ja ∧ einvernehmlichAufloesbar true true = .ja ∧
    einvernehmlichAufloesbar true false = .offen ∧ kuendigungWegenFlaeche 1000000 2000000 true = .offen := by decide

example : pachtjahrEnde 2027 = ⟨2027, 12, 31⟩ := by decide
example : fortsetzungDerUebrigen 1 0 true = .nein ∧ fortsetzungDerUebrigen 2 0 true = .offen ∧
    fortsetzungDerUebrigen 2 1 true = .ja ∧
    fortsetzungDerUebrigen 2 1 false = .nein := by decide
example : verpaechterDarfKuendigen ⟨2027, 6, 2⟩ 2 none .nein false false = some .nein ∧
    verpaechterDarfKuendigen ⟨2025, 3, 18⟩ 0 none .ja false false = some .ja := by decide +kernel

/- Vor 2000 wird nicht gerechnet. -/
example : kuendigungRechtzeitig 1999 ⟨1999, 6, 1⟩ = .offen ∧ karteNichtGeloest 1999 ⟨2000, 6, 1⟩ musterKeinGrund = .offen := by
  decide

/- Ab dem Jahr 2000 wird gerechnet. -/
example : kuendigungRechtzeitig 2000 ⟨2000, 6, 1⟩ = .ja ∧ karteNichtGeloest 2000 ⟨2001, 6, 1⟩ musterKeinGrund = .ja := by
  decide +kernel
/- Die Entscheidungsfrist lief in die Unterbrechung des Frühjahrs 2020. -/
example : genehmigtDurchFristablauf false ⟨2020, 2, 15⟩ none ⟨2020, 4, 16⟩ = some .offen := by decide +kernel

/- Wird die Jagdkarte verweigert, fehlt die Eignung zur Pacht. -/
example : (bewerberMitKarte musterBewerber (Jagdkarte.beispielBewerber 30 false .nein)).karteZuVerweigern = .ja ∧
    (bewerberMitKarte musterBewerber (Jagdkarte.beispielBewerber 30 false .ja)).karteZuVerweigern = .nein ∧
    geeignet ⟨2027, 1, 10⟩ false (bewerberMitKarte musterBewerber (Jagdkarte.beispielBewerber 30 false .nein)) = some .nein := by
  decide +kernel

end AustrianLawLean.KtnJG.Pacht
