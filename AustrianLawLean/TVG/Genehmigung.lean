import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende

/-!
# Tierversuchsgesetz 2012: Schweregrade, Unzulässigkeit, Wiederverwendung, Entscheidungsfrist und Strafrahmen (TVG 2012)

Keine Rechtsauskunft. Siehe README.

Vorausgesetzt wird in allen Funktionen, dass das Gesetz anwendbar ist (§ 1 Abs 1: geschützte Tiere; Abs 2: ausgenommene Praktiken).

Fassung: RIS, Bundesrecht, geltende Fassung vom 23. Dezember 2026, Tierversuchsgesetz 2012, BGBl. I Nr. 114/2012, zuletzt geändert durch
BGBl. I Nr. 76/2020 und BGBl. I Nr. 50/2025 (Gesetzesnummer 20008142). Dokumentnummern: Gesamtfassung `NOR40224543`; § 3 `NOR40145497`;
§ 4 `NOR40145541`; § 9 `NOR40145547`; § 26 `NOR40224548`; § 30 `NOR40145524`; § 39 `NOR40145533`; § 42 `NOR40145542`; § 44 `NOR40271213`.

## Geltungsbeginn

Das Gesetz gilt seit 1. Jänner 2013 (§ 44 Abs 1); es ersetzt das Tierversuchsgesetz, BGBl. Nr. 501/1989 (§ 44 Abs 2). Die Übergangsbestimmungen
(§ 42) betreffen Verfahren und Genehmigungen aus der Zeit bis 2013 und 2017 und sind hier nicht modelliert, mit Ausnahme des Abs 10:
§ 4 Z 10 ist bis zum Ablauf des 10. Juli 2013 nicht anzuwenden (`unzulaessigAm`). Die Funktionen ohne Stichtag gelten ab dem 1. Jänner 2013,
die Ziffer 10 in `unzulaessig` aber erst ab dem 11. Juli 2013. Für Genehmigungen aus dem alten Recht (§ 42 Abs 3) und für Projekte, die nach
§ 9 des Tierversuchsgesetzes 1988 keiner Genehmigung bedurften (Abs 4), gelten bis Ende 2017 die früheren Regeln über Projekte (statt §§ 26
und 28 bis 31, also auch statt § 30); die §§ 16, 18 und 27 gelten für die Fälle des Abs 4 trotzdem (VwGH Ra 2020/10/0124). In den Fällen des
§ 42 Abs 1 bis 4 ist nach Abs 5 nur ein Teil der Ziffern des § 39 strafbar.

Frühere Fassungen, am 23. Dezember 2026 nachgelesen: §§ 3, 4, 9, 30 und 39 stehen in den Dokumenten von 2012; § 26 Abs 4 und 5 lauteten in der
Fassung zum 1. Februar 2013 (`NOR40145520`) wie heute (die Änderungen 2020 betreffen nach § 44 Abs 5 nur Abs 2 Z 5 und Abs 8 Z 2).

## Modellierte Bestimmungen

* **§ 3 Abs 1 TVG (Schweregrade):** vier Stufen: „keine Wiederherstellung der Lebensfunktion“, „gering“, „mittel“, „schwer“.
* **§ 4 TVG (unzulässige Tierversuche), Auszug:** „Ein Tierversuch ist jedenfalls unzulässig, wenn 1. es eine wissenschaftlich
  zufriedenstellende und rechtlich zulässige Methode oder Versuchsstrategie gibt, bei der keine lebenden Tiere verwendet werden, …
  5. der Tierversuch an a) allen Arten und Unterarten der Schimpansen …, Bonobos … und Gorillas …, sowie … Orang Utans … und Gibbons … oder b)
  streunenden oder verwilderten Tieren durchgeführt werden soll, … 10. der Tierversuch gemäß Art. 18 der Verordnung (EG) Nr. 1223/2009 über
  kosmetische Mittel … unzulässig ist, …“ Die Ziffern 2 bis 4, 6 bis 9, 9a (bis 10. Juli 2013) und 11 bleiben außerhalb dieses Moduls.
* **§ 9 Abs 1 TVG (erneute Verwendung):** „Tiere, die bereits in einem oder mehreren Tierversuchen verwendet wurden, dürfen nur dann in einem
  neuen Tierversuch, für den auch andere, zuvor noch nicht verwendete Tiere verwendet werden könnten, verwendet werden, wenn 1. der tatsächliche Schweregrad des vorherigen Tierversuchs „gering“ oder „mittel“ war, 2. der
  allgemeine Gesundheitszustand und das Wohlergehen der Tiere erwiesenermaßen vollständig wiederhergestellt ist, 3. der weitere Tierversuch
  als „gering“, „mittel“ oder „keine Wiederherstellung der Lebensfunktion“ eingestuft ist und 4. eine tierärztliche Empfehlung vorliegt, …“
* **§ 26 Abs 3 TVG (vereinfachter Fall):** „Der Umfang von Anträgen ist auf das in der Verordnung gemäß § 43 Abs. 1 Z 6 vorgesehene Ausmaß
  reduziert, wenn: 1. das Projekt auf Gesetzes- oder Verordnungsebene oder auf Grund unmittelbar anwendbarer Rechtsakte der Europäischen
  Gemeinschaften oder Europäischen Union vorgesehen ist oder die Tiere zu Produktionszwecken oder diagnostischen Zwecken nach bewährten
  Methoden verwendet werden, 2. nur Tierversuche durchgeführt werden sollen, die als a) „keine Wiederherstellung der Lebensfunktion“ …
  oder b) „gering“ … oder c) „mittel“ … eingestuft sind und 3. keine nichtmenschlichen Primaten verwendet werden.“
* **§ 26 Abs 4 und 5 TVG (Entscheidungsfrist):** „Entscheidungen über Genehmigungen gemäß Abs. 6 haben innerhalb von sechs Wochen nach Einlangen
  des vollständig und korrekt ausgefüllten Antrags zu ergehen. In den Fällen des Abs. 3 beträgt die Entscheidungsfrist drei Wochen, wobei eine
  Erstreckung der Entscheidungsfrist gemäß Abs. 5 ausgeschlossen ist.“ Abs 5: „Die zuständige Behörde darf die Entscheidungsfrist um höchstens
  15 Werktage erstrecken, wenn dies 1. durch den komplexen oder interdisziplinären Charakter des Projekts gerechtfertigt ist, 2. der
  Antragstellerin oder dem Antragsteller ausreichend begründet wird und 3. innerhalb der ursprünglichen Entscheidungsfrist mitgeteilt wird.“
* **§ 30 Abs 1 und 2 TVG (rückblickende Bewertung):** „Eine rückblickende Bewertung ist jedenfalls durchzuführen, wenn 1. die zuständige Behörde
  dies in ihrer Projektbeurteilung … ausspricht oder 2. Projekte die Verwendung nichtmenschlicher Primaten vorsehen oder 3. Projekte als „schwer“
  … eingestufte Tierversuche umfassen. (2) Für Projekte, die ausschließlich als „gering“ … oder „keine Wiederherstellung der Lebensfunktion“ …
  eingestufte Tierversuche umfassen, ist keine rückblickende Bewertung erforderlich.“
* **§ 39 Abs 1 bis 3 TVG (Strafen, Auszug):** „… begeht eine Verwaltungsübertretung und ist von der Bezirksverwaltungsbehörde bei vorsätzlicher
  Begehung mit Geldstrafe bis zu 10 000 Euro, im Wiederholungsfall bis zu 20 000 Euro, zu bestrafen. Die fahrlässige Begehung ist mit Geldstrafe
  bis zu 5 000 Euro, im Wiederholungsfall bis zu 10 000 Euro, zu bestrafen.“ Abs 2 (andere Pflichten, etwa Aufzeichnungen): bei Vorsatz bis
  5 000 Euro, im Wiederholungsfall bis zu 10 000 Euro, bei Fahrlässigkeit bis 2 500 Euro, im Wiederholungsfall bis 5 000 Euro. Abs 3: „Eine
  Verwaltungsübertretung nach den Abs. 1 und 2 liegt nicht vor, wenn die Tat den Tatbestand einer in die Zuständigkeit der Gerichte fallenden
  strafbaren Handlung bildet.“

## Lesarten

* **Wiederholungsfall (Lesart):** „im Wiederholungsfall bis zu … Euro“ ist als eigener Höchstbetrag gelesen, nicht als Zuschlag. Der Wortlaut
  nennt ausdrücklich einen Betrag; eine Verdopplung ist dort nicht gesagt, sie stimmt aber mit den Zahlen überein (`tvg_wiederholung_verdoppelt`).
* **Abs 3 bei § 26:** Die drei Ziffern sind mit ‚und‘ verbunden. Ziffer 1 (gesetzlich vorgesehen oder Produktions- oder Diagnosezwecke nach
  bewährten Methoden) ist eine Wertung, Ziffer 2 folgt aus den Schweregraden, Ziffer 3 aus der Verwendung von Primaten. Ein Projekt hat
  mindestens einen Tierversuch (§ 2 Z 2); ist keiner angegeben, bleibt Ziffer 2 offen.
* **Mitteilung nach § 26 Abs 5 Z 3 (Lesart):** Die ursprüngliche Frist von sechs Wochen ab Einlangen des vollständigen Antrags endet
  rechnerisch am selben Wochentag sechs Wochen später. Ob dieses Ende an einem freien Tag auf den nächsten Werktag rückt (§ 33 Abs 2 AVG),
  wenn es um eine Frist der Behörde geht, lässt das Modell offen: Bis zum rechnerischen Ende ist die Mitteilung rechtzeitig, nach dem
  verschobenen Ende verspätet, dazwischen offen.
* **§ 9 (Lesart):** ‚dürfen nur dann … verwendet werden, wenn‘: Fehlt Z 2, Z 3 oder Z 4, ist es `nein`, denn Abs 2 erlaubt eine Abweichung nur
  von Z 1. Fehlt nur Z 1, bleibt es `offen` (Ausnahmegenehmigung nach Abs 2: `erneuteVerwendungAbs2`). Kommen keine anderen Tiere in Betracht,
  beschränkt Abs 1 nichts; das Modell sagt dann `offen`.
* **Abs 1 vor Abs 2 (Lesart):** § 30 Abs 1 sagt „jedenfalls“, Abs 2 „ist keine … erforderlich“. Ordnet die Behörde die Bewertung an oder
  werden Primaten verwendet, geht Abs 1 im Modell auch dann vor, wenn alle Tierversuche nur ‚gering‘ sind.

## Rechtsprechung

Abfrage `ris.py judikatur "TierversuchsG 2012"` (Norm, nur Rechtssätze; so führt das RIS das Gesetz) am 23. Dezember 2026: VwGH 5
Rechtssätze, OGH und VfGH je 0. Alle fünf gelesen:

* **VwGH Ra 2021/10/0095, 27. 10. 2023:** Ein Antrag auf Genehmigung eines Projekts muss die Projektleitung enthalten (§ 26 Abs 2 Z 2, § 27).
  Wird deshalb nach § 26 Abs 7 Z 2 abgewiesen, braucht es Feststellungen zur Person und deren rechtliche Beurteilung.
* **VwGH Ra 2020/10/0124, 14. 3. 2022** (zwei Rechtssätze): Auf Übergangsfälle nach § 42 Abs 4 sind die §§ 16, 18 und 27 anwendbar, strafbar
  nach § 39 Abs 1 Z 10, 11 und 17; Bewilligungen nach dem Gesetz von 1988 sind keine Voraussetzung dafür, dass ein Übergangsfall vorliegt.
* **VwGH Ro 2019/10/0019, 12. 10. 2020** (zwei Rechtssätze): Tierversuche an Universitäten sind in Gesetzgebung und Vollziehung Bundessache;
  die Zuständigkeit der Landeshauptleute betrifft nur Versuche außerhalb des universitären Bereichs.

Keiner der fünf Sätze entscheidet eine der Lesarten oben oder widerspricht einem Ergebnis; Ra 2020/10/0124 steht oben beim Übergangsrecht.
Landesverwaltungsgerichte nach Norm, 23. 12. 2026: zu § 4 0 Treffer, zu § 39 und zu § 26 je dieselbe eine Entscheidung (LVwG
Niederösterreich LVwG-S-737/001-2019, 13. 7. 2020: welches Mitglied des Rektorats einer Universität verantwortlich ist). Sie betrifft keine
der gerechneten Bestimmungen in ihrem Inhalt. Kein Rechtsprechungssatz in diesem Modul.

## Befunde

* **Schweigen ist nicht „zulässig“ (`unzulaessig_nie_nein`):** Ohne feststehenden Tatbestand und ohne Ersatzmethode bleibt die Unzulässigkeit
  `offen`, weil die übrigen Ziffern des § 4 hier nicht modelliert sind. Das Modell sagt nie „nein“.
* **Nur leichte Versuche lösen für sich keine rückblickende Bewertung aus (`nur_leicht_keine_pflicht`):** Ein Projekt, das nur gering oder ohne
  Wiederherstellung ist, braucht keine rückblickende Bewertung, außer die Behörde ordnet sie an oder Primaten werden verwendet.
* **Ein schwerer neuer Tierversuch scheidet aus, wenn andere Tiere in Betracht kommen (`schwer_neu_nein`):** Die Ausnahme des § 9 Abs 2
  hilft nur über die Schwere des früheren Tierversuchs hinweg, nicht über die des neuen.

## Nicht modelliert

* In diesem Modul nicht, aber in den Nachbarmodulen: §§ 1, 2 Z 1, 4 (alle Ziffern), 5 bis 8, 9 Abs 2 und 10 bis 15 in `TVG/Tierversuch.lean`;
  §§ 16, 19 bis 24 und 32 in `TVG/Betriebe.lean`; §§ 26 Abs 1, 2, 7 und 9, 27, 28, 31 und 42 Abs 7 in `TVG/Projekt.lean`; die Tatbestände des
  § 39, § 40 und § 42 Abs 1 bis 6 in `TVG/Uebergang.lean`.
* Der reduzierte Umfang des Antrags nach § 26 Abs 3 (Verordnung), das Ende der erstreckten Frist (nur die Zahl der Werktage wird genannt) und
  der Tag der Entscheidung, § 29 (Projektbeurteilung).
* §§ 17, 18, 25, 33 bis 38, 41, 43 und 45 sowie die Verordnungen nach § 43.
-/

-- Modultabelle: §§ 3, 4, 9, 26, 30, 39, 44 TVG 2012 | `nur_leicht_keine_pflicht`, `schwer_neu_nein`, `unzulaessig_nie_nein`

namespace AustrianLawLean.TVG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Schweregrade des § 3 Abs 1 TVG 2012. -/
inductive Schwere where
  | keineWiederherstellung
  | gering
  | mittel
  | schwer
  deriving DecidableEq, Repr

/-- § 4 TVG 2012 (nur die Ziffern 5 und 10 als feststehende Fälle, Ziffer 1 als Wertung): der Tierversuch ist unzulässig. Feststehend
    schlägt offen: trifft ein feststehender Tatbestand zu, ist das Ergebnis `ja`. Sonst gilt nur die Ersatzmethode der Ziffer 1 als `ja`;
    alles andere bleibt `offen`, weil diese Funktion die übrigen Ziffern nicht prüft (kein `nein`; alle Ziffern: `verbotsgrundNach4`). Ziffer 10 darf hier erst ab dem 11. Juli 2013
    als feststehend übergeben werden (§ 42 Abs 10); für frühere Tage `unzulaessigAm` benützen. -/
def unzulaessig (feststehend : Bool) (ersatzOhneTiere : Wertung) : Wertung :=
  if feststehend then .ja
  else match ersatzOhneTiere with
    | .ja => .ja
    | _ => .offen

/-- § 4 TVG 2012 am Stichtag, mit den Ziffern 5 und 10 getrennt: Z 10 ist erst ab dem 11. 7. 2013 anzuwenden (§ 42 Abs 10). Vor dem
    1. 1. 2013 galt das Tierversuchsgesetz 1989 (`offen`). -/
def unzulaessigAm (stichtag : Datum) (z5 z10 : Bool) (ersatzOhneTiere : Wertung) : Wertung :=
  if Datum.lt stichtag ⟨2013, 1, 1⟩ then .offen
  else unzulaessig (z5 || (z10 && Datum.le ⟨2013, 7, 11⟩ stichtag)) ersatzOhneTiere

/-- § 30 Abs 1 TVG 2012: rückblickende Bewertung ist jedenfalls durchzuführen, wenn die Behörde sie ausspricht, Primaten verwendet werden
    oder ein „schwer“ eingestufter Tierversuch vorkommt. Die Schweregrade sind eine Liste der Tierversuche des Projekts.
    `false` heißt: keiner der drei Gründe des Abs 1 liegt vor. Bei „mittel“ hängt die Bewertung also am Ausspruch der Behörde (Z 1). -/
def rueckblickendPflichtig (behoerde primaten : Bool) (schweregrade : List Schwere) : Bool :=
  behoerde || primaten || schweregrade.any (fun s => s == .schwer)

/-- § 30 Abs 2 TVG 2012: Projekte, die ausschließlich „gering“ oder „keine Wiederherstellung der Lebensfunktion“ umfassen. -/
def nurLeicht (schweregrade : List Schwere) : Bool :=
  schweregrade.all (fun s => s == .gering || s == .keineWiederherstellung)

/-- § 9 Abs 1 TVG 2012 (`ja` heißt nur: § 9 steht nicht entgegen; ein früherer Versuch ohne Wiederherstellung der Lebensfunktion kommt bei
    einem lebenden Tier nicht vor und bleibt `offen`): erneute Verwendung eines Tieres. Abs 1 greift nur, wenn für den neuen Tierversuch auch andere, noch nicht verwendete
    Tiere in Betracht kommen (`andere`, Tatsache); sonst `offen`. Ist der neue Tierversuch „schwer“ oder fehlen Wiederherstellung oder
    tierärztliche Empfehlung (Z 2 bis 4), ist es `nein`: Abs 2 weicht nur von Z 1 ab. War nur der frühere Tierversuch nicht „gering“ oder
    „mittel“, bleibt es `offen` (Genehmigung nach Abs 2: `erneuteVerwendungAbs2`). -/
def erneuteVerwendung (andere : Bool) (vorher neu : Schwere) (wiederhergestellt tieraerztlicheEmpfehlung : Bool) : Wertung :=
  if !andere then .offen
  else if neu == .schwer || !wiederhergestellt || !tieraerztlicheEmpfehlung then .nein
  else if vorher == .gering || vorher == .mittel then .ja
  else .offen

/-- § 26 Abs 3 TVG 2012: liegt der vereinfachte Fall vor? Ziffer 2 (nur Tierversuche bis „mittel“) und Ziffer 3 (keine nichtmenschlichen
    Primaten) sind Tatsachen; fehlt eine, ist es `nein`, auch wenn Ziffer 1 offen ist. Sonst entscheidet die Wertung zur Ziffer 1. Ohne
    Angabe eines Tierversuchs bleibt es `offen`. -/
def vereinfachtAbs3 (vorgesehenOderBewaehrt : Wertung) (schweregrade : List Schwere) (primaten : Bool) : Wertung :=
  if primaten || schweregrade.any (fun s => s == .schwer) then .nein
  else if schweregrade.isEmpty then .offen
  else vorgesehenOderBewaehrt

/-- § 26 Abs 4 TVG 2012: Entscheidungsfrist in Tagen ab Einlangen des vollständigen Antrags: sechs Wochen (42 Tage), im Fall des Abs 3 drei
    Wochen (21 Tage). Hängt Abs 3 an der offenen Ziffer 1, ist die Frist ungeklärt (`none`). -/
def entscheidungsfristTage (vorgesehenOderBewaehrt : Wertung) (schweregrade : List Schwere) (primaten : Bool) : Option Nat :=
  match vereinfachtAbs3 vorgesehenOderBewaehrt schweregrade primaten with
  | .ja => some 21
  | .nein => some 42
  | .offen => none

/-- § 26 Abs 5 Z 3 TVG 2012: wurde die Erstreckung innerhalb der ursprünglichen Frist (sechs Wochen ab Einlangen) mitgeteilt? Ob das Ende
    der Frist an einem freien Tag rückt, ist offen (siehe Kopf, Lesarten). -/
def mitteilungRechtzeitig (antragEingang mitteilung : Datum) : Wertung :=
  Fristende.rechtzeitigMitOderOhneVerschiebung (antragEingang.plusTage 42) mitteilung

/-- § 26 Abs 5 TVG 2012: um wie viele Werktage darf die Frist höchstens erstreckt werden? Im Fall des Abs 3 gar nicht (Abs 4). Sonst 15, wenn
    das Projekt wegen seines komplexen oder interdisziplinären Charakters die Erstreckung rechtfertigt (Z 1), sie ausreichend begründet wird
    (Z 2) und innerhalb der ursprünglichen Frist mitgeteilt wird (Z 3). Fehlt eines davon: 0. Hängt das Ergebnis an einer offenen Frage: `none`. -/
def erstreckungWerktage (vorgesehenOderBewaehrt : Wertung) (schweregrade : List Schwere) (primaten : Bool)
    (komplexOderInterdisziplinaer begruendet : Wertung) (antragEingang mitteilung : Datum) : Option Nat :=
  let vereinfacht := vereinfachtAbs3 vorgesehenOderBewaehrt schweregrade primaten
  let rechtzeitig := mitteilungRechtzeitig antragEingang mitteilung
  if vereinfacht == .ja || komplexOderInterdisziplinaer == .nein || begruendet == .nein || rechtzeitig == .nein then some 0
  else if vereinfacht == .nein && komplexOderInterdisziplinaer == .ja && begruendet == .ja && rechtzeitig == .ja then some 15
  else none

/-- § 39 Abs 1 TVG 2012: Höchstbetrag in Cent je nach Vorsatz und Wiederholung. -/
def hoechststrafeAbs1 (vorsatz wiederholt : Bool) : Nat :=
  match vorsatz, wiederholt with
  | true, false => 1000000
  | true, true => 2000000
  | false, false => 500000
  | false, true => 1000000

/-- § 39 Abs 2 TVG 2012: Höchstbetrag in Cent je nach Vorsatz und Wiederholung. -/
def hoechststrafeAbs2 (vorsatz wiederholt : Bool) : Nat :=
  match vorsatz, wiederholt with
  | true, false => 500000
  | true, true => 1000000
  | false, false => 250000
  | false, true => 500000

/-- § 39 Abs 3 TVG 2012: ist die Tat gerichtlich strafbar, liegt keine Verwaltungsübertretung nach Abs 1 oder 2 vor (`nein`). Sonst sagt diese
    Funktion nicht, ob ein Tatbestand erfüllt ist (`offen`). -/
def verwaltungsuebertretungNachAbs3 (gerichtlichStrafbar : Bool) : Wertung :=
  if gerichtlichStrafbar then .nein else .offen

/-- Das Gesetz gilt seit 1. 1. 2013 (§ 44 Abs 1). Für einen Stichtag davor gilt es nicht (`nein`); es ersetzt dann das Tierversuchsgesetz
    1989 (§ 44 Abs 2), das hier nicht modelliert ist. -/
def inKraftAm (stichtag : Datum) : Wertung :=
  if Datum.lt stichtag ⟨2013, 1, 1⟩ then .nein else .ja

/-- § 39 Abs 1 am Stichtag der Tat: vor dem 1. 1. 2013 nicht dieses Gesetz (`none`). -/
def hoechststrafeAbs1Am (stichtag : Datum) (vorsatz wiederholt : Bool) : Option Nat :=
  if Datum.lt stichtag ⟨2013, 1, 1⟩ then none else some (hoechststrafeAbs1 vorsatz wiederholt)

/-- § 39 Abs 2 am Stichtag der Tat: vor dem 1. 1. 2013 nicht dieses Gesetz (`none`). -/
def hoechststrafeAbs2Am (stichtag : Datum) (vorsatz wiederholt : Bool) : Option Nat :=
  if Datum.lt stichtag ⟨2013, 1, 1⟩ then none else some (hoechststrafeAbs2 vorsatz wiederholt)

/-! ## Beispiele -/

example : unzulaessig true .offen = .ja := by decide
example : unzulaessig false .ja = .ja := by decide
example : unzulaessig false .nein = .offen := by decide
example : unzulaessig false .offen = .offen := by decide
example : rueckblickendPflichtig false false [.gering, .keineWiederherstellung] = false := by decide
example : rueckblickendPflichtig false false [.gering, .schwer] = true := by decide
example : rueckblickendPflichtig false true [.gering] = true := by decide
example : rueckblickendPflichtig true false [.gering] = true := by decide
example : nurLeicht [.gering, .keineWiederherstellung] = true := by decide
example : nurLeicht [.gering, .mittel] = false := by decide
example : erneuteVerwendung true .gering .mittel true true = .ja := by decide
example : erneuteVerwendung true .schwer .gering true true = .offen := by decide
example : erneuteVerwendung true .gering .schwer true true = .nein := by decide
example : erneuteVerwendung true .gering .mittel false true = .nein := by decide
example : erneuteVerwendung true .gering .mittel true false = .nein := by decide
example : erneuteVerwendung false .gering .mittel true true = .offen := by decide
example : unzulaessigAm ⟨2012, 12, 31⟩ true false .offen = .offen := by decide
example : unzulaessigAm ⟨2013, 1, 1⟩ true false .offen = .ja := by decide
example : unzulaessigAm ⟨2013, 7, 10⟩ false true .offen = .offen := by decide
example : unzulaessigAm ⟨2013, 7, 11⟩ false true .offen = .ja := by decide
-- § 26 Abs 3 und 4: je Ziffer ein Fall
example : entscheidungsfristTage .ja [.gering, .mittel, .keineWiederherstellung] false = some 21 := by decide
example : entscheidungsfristTage .nein [.gering] false = some 42 := by decide
example : entscheidungsfristTage .offen [.gering] false = none := by decide
example : entscheidungsfristTage .ja [.gering, .schwer] false = some 42 := by decide
example : entscheidungsfristTage .offen [.schwer] false = some 42 := by decide
example : entscheidungsfristTage .ja [.gering] true = some 42 := by decide
example : entscheidungsfristTage .ja [] false = none := by decide
example : entscheidungsfristTage .ja [] true = some 42 := by decide
-- § 26 Abs 5 Z 3: Antrag am 2. März 2026, die sechs Wochen enden am Montag, 13. April
example : mitteilungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 4, 13⟩ = .ja ∧ mitteilungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 4, 14⟩ = .nein := by decide
-- Antrag am 2. April 2026: das Ende fällt auf Christi Himmelfahrt (14. Mai); der 15. Mai ist offen, der 18. Mai verspätet
example : mitteilungRechtzeitig ⟨2026, 4, 2⟩ ⟨2026, 5, 14⟩ = .ja ∧ mitteilungRechtzeitig ⟨2026, 4, 2⟩ ⟨2026, 5, 15⟩ = .offen ∧
    mitteilungRechtzeitig ⟨2026, 4, 2⟩ ⟨2026, 5, 18⟩ = .nein := by decide
example : erstreckungWerktage .nein [.schwer] false .ja .ja ⟨2026, 3, 2⟩ ⟨2026, 4, 13⟩ = some 15 := by decide
example : erstreckungWerktage .nein [.schwer] false .nein .ja ⟨2026, 3, 2⟩ ⟨2026, 4, 13⟩ = some 0 := by decide
example : erstreckungWerktage .nein [.schwer] false .ja .nein ⟨2026, 3, 2⟩ ⟨2026, 4, 13⟩ = some 0 := by decide
example : erstreckungWerktage .nein [.schwer] false .ja .ja ⟨2026, 3, 2⟩ ⟨2026, 4, 14⟩ = some 0 := by decide
example : erstreckungWerktage .ja [.gering] false .ja .ja ⟨2026, 3, 2⟩ ⟨2026, 4, 13⟩ = some 0 := by decide
example : erstreckungWerktage .offen [.gering] false .ja .ja ⟨2026, 3, 2⟩ ⟨2026, 4, 13⟩ = none := by decide
example : erstreckungWerktage .offen [.gering] false .nein .ja ⟨2026, 3, 2⟩ ⟨2026, 4, 13⟩ = some 0 := by decide
example : erstreckungWerktage .nein [.schwer] false .offen .ja ⟨2026, 3, 2⟩ ⟨2026, 4, 13⟩ = none := by decide
example : erstreckungWerktage .nein [.schwer] false .ja .offen ⟨2026, 3, 2⟩ ⟨2026, 4, 13⟩ = none := by decide
example : erstreckungWerktage .nein [.schwer] false .ja .ja ⟨2026, 4, 2⟩ ⟨2026, 5, 15⟩ = none := by decide
example : hoechststrafeAbs1 true true = 2000000 := by decide
example : hoechststrafeAbs2 false false = 250000 := by decide
example : hoechststrafeAbs2Am ⟨2012, 12, 31⟩ true false = none := by decide
example : hoechststrafeAbs2Am ⟨2013, 1, 1⟩ true false = some 500000 := by decide
example : verwaltungsuebertretungNachAbs3 true = .nein := by decide
example : verwaltungsuebertretungNachAbs3 false = .offen := by decide
example : rueckblickendPflichtig false false [.mittel] = false := by decide
example : erneuteVerwendung true .gering .keineWiederherstellung true true = .ja := by decide
example : hoechststrafeAbs1 false false = 500000 := by decide
example : hoechststrafeAbs1 false true = 1000000 := by decide
example : inKraftAm ⟨2012, 12, 31⟩ = .nein := by decide
example : inKraftAm ⟨2013, 1, 1⟩ = .ja := by decide
example : hoechststrafeAbs1Am ⟨2012, 12, 31⟩ true false = none := by decide
example : hoechststrafeAbs1Am ⟨2026, 1, 1⟩ true false = some 1000000 := by decide
example : hoechststrafeAbs1Am ⟨2013, 1, 1⟩ true false = some 1000000 := by decide

/-! ## Sätze -/

/-- Eine feststehende Unzulässigkeit entscheidet die Frage, auch wenn die Ersatzmethode offen ist. Ausgewiesen: entfaltet die Definition. -/
theorem unzulaessig_feststehend_schlaegt_offen (w : Wertung) : unzulaessig true w = .ja := by
  unfold unzulaessig
  simp

/-- Das Modell sagt nie „nein“ zur Unzulässigkeit: Schweigen des Textes ist kein „zulässig“. -/
theorem unzulaessig_nie_nein (f : Bool) (w : Wertung) : unzulaessig f w ≠ .nein := by
  cases f <;> cases w <;> decide

/-- Ein Projekt, das nur gering oder ohne Wiederherstellung ist, und ohne Behördenanordnung und ohne Primaten, braucht keine rückblickende
    Bewertung (§ 30 Abs 2 im Zusammenspiel mit Abs 1). -/
theorem nur_leicht_keine_pflicht (s : List Schwere) (h : nurLeicht s = true) :
    rueckblickendPflichtig false false s = false := by
  induction s with
  | nil => rfl
  | cons x xs ih =>
    simp only [nurLeicht, List.all_cons, Bool.and_eq_true] at h
    cases x <;> simp_all [rueckblickendPflichtig, nurLeicht]

/-- Ein „schwer“ eingestufter neuer Tierversuch ist nie `ja`, egal wie die übrigen Voraussetzungen liegen. -/
theorem schwer_nie_ja (a : Bool) (v : Schwere) (g e : Bool) : erneuteVerwendung a v .schwer g e ≠ .ja := by
  cases a <;> cases v <;> cases g <;> cases e <;> decide

/-- Kommen andere Tiere in Betracht, ist ein schwerer neuer Tierversuch mit diesem Tier ausgeschlossen (§ 9 Abs 1 Z 3; Abs 2 weicht nur
    von Z 1 ab). -/
theorem schwer_neu_nein (v : Schwere) (g e : Bool) : erneuteVerwendung true v .schwer g e = .nein := by
  cases v <;> cases g <;> cases e <;> decide

/-- Die Strafbeträge bei Wiederholung betragen das Doppelte des Grundbetrags (§ 39 Abs 1 und 2). Ausgewiesen: folgt aus den Zahlen. -/
theorem tvg_wiederholung_verdoppelt (v : Bool) :
    hoechststrafeAbs1 v true = 2 * hoechststrafeAbs1 v false ∧
      hoechststrafeAbs2 v true = 2 * hoechststrafeAbs2 v false := by
  cases v <;> decide

/-- Ein schwerer Tierversuch oder die Verwendung von Primaten schließt den vereinfachten Fall aus: es bleibt bei sechs Wochen, gleich wie die
    Ziffer 1 zu beurteilen ist (§ 26 Abs 3 und 4). -/
theorem schwer_oder_primaten_sechs_wochen (w : Wertung) (s : List Schwere) (p : Bool)
    (h : p = true ∨ Schwere.schwer ∈ s) : entscheidungsfristTage w s p = some 42 := by
  have hv : vereinfachtAbs3 w s p = .nein := by
    unfold vereinfachtAbs3
    rcases h with h | h
    · simp [h]
    · have : s.any (fun s => s == .schwer) = true := List.any_eq_true.2 ⟨_, h, rfl⟩
      simp [this]
  simp [entscheidungsfristTage, hv]

/-- Gilt die dreiwöchige Frist, ist jede Erstreckung ausgeschlossen (§ 26 Abs 4 letzter Halbsatz). -/
theorem drei_wochen_keine_erstreckung (w : Wertung) (s : List Schwere) (p : Bool) (k b : Wertung) (e m : Datum)
    (h : entscheidungsfristTage w s p = some 21) : erstreckungWerktage w s p k b e m = some 0 := by
  have hv : vereinfachtAbs3 w s p = .ja := by
    unfold entscheidungsfristTage at h
    split at h <;> simp_all
  simp [erstreckungWerktage, hv]

end AustrianLawLean.TVG
