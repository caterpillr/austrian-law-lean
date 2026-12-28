import AustrianLawLean.ASchG.Arbeitsstoffe

/-!
# Gefährliche Stoffe ermitteln, ersetzen und melden (§§ 41, 42 ASchG)

Fassung: RIS, ArbeitnehmerInnenschutzgesetz (Gesetzesnummer `10008910`), geltende Fassung am 28. Dezember 2026. § 41 (`NOR40170192`), § 42 (`NOR40170193`).

Dazu aus der Grenzwerteverordnung 2025 (BGBl. II Nr. 253/2001): § 11 (`NOR40020037`), § 12 (`NOR40020038`), § 13 (`NOR40274762`), § 22 (`NOR40274765`). Aus der Verordnung biologische Arbeitsstoffe (BGBl. II Nr. 237/1998): § 1 (`NOR40172372`), § 11 (`NOR12115750`).

* **Etikett:** Auf eine Kennzeichnung darf sich der Betrieb verlassen, solange er nichts anderes weiß. Steht nichts drauf, darf er annehmen, dass keine Kennzeichnung nötig war.
* **Ersetzen:** Gibt es einen harmloseren Stoff mit gleichwertigem Ergebnis, sind krebserzeugende, erbgutverändernde, fortpflanzungsgefährdende und gefährliche biologische Stoffe verboten. Bei anderen gefährlichen Stoffen gilt das nur, wenn der Aufwand vertretbar ist.
* **Melden:** Krebserzeugende und ähnlich gefährliche Stoffe sind dem Arbeitsinspektorat vor Beginn schriftlich zu melden, die erste gezielte Verwendung biologischer Stoffe der Gruppen 2 bis 4 mindestens 30 Tage vorher. Kommen Keime nur nebenbei vor, etwa im Spital, ist die Meldung `offen`.
* **Asbest:** Arbeiten mit Asbeststaub sind jedes Mal vor Beginn schriftlich zu melden, auch beim Abbruch oder beim Entfernen alter Platten. Nur für kurze, harmlose Arbeiten gibt es Ausnahmen (§ 22 der Grenzwerteverordnung).
* **Ganz verboten:** vier krebserzeugende Stoffe, etwa Benzidin (§ 12 der Grenzwerteverordnung). Unter 0,1 Prozent Gehalt gilt dieses Verbot nicht, die Pflicht zum Ersatz aber schon.
* **Seit wann:** beide Paragrafen gelten in dieser Fassung seit 1. Juni 2015. Frühere Zeiten sind nicht geprüft.

## Rechtsprechung

Gesucht am 28. Dezember 2026 (nur Rechtssätze): VwGH, OGH und VfGH zu `ASchG §41` und `§42`. Keine Treffer.

## Zweifel

* **Verdacht auf Krebs (Kategorie 2):** § 11 der Grenzwerteverordnung nimmt diese Stoffe von der Meldung und vom strengen Verbot aus. Für Stoffe, die nur im Verdacht stehen, das Erbgut oder die Fortpflanzung zu schädigen, gibt es keine solche Ausnahme. Das Modell behandelt sie streng nach dem Gesetz. § 13 der Verordnung, der den Inhalt der Meldung regelt, nennt in der Überschrift aber nur die Kategorien 1A und 1B.
* **Keime ohne Absicht:** Im Spital oder in der Kläranlage kommen Beschäftigte mit Keimen in Kontakt, ohne dass das der Zweck der Arbeit ist. Das Gesetz verlangt die Meldung der „erstmaligen Verwendung“, die Verordnung regelt sie nur für die beabsichtigte Verwendung. Das Ergebnis ist `offen`.
* **Labor:** Gemeint sind Labors in Forschung und Entwicklung. Klinische, tierärztliche und allgemein diagnostische Labors nimmt die Verordnung aus (§ 1 Abs 3 Z 2). Für sie ist die Meldung ebenfalls `offen`.
* **Krebserzeugende Stoffe weiter verwenden:** § 42 Abs 5 verlangt die Meldung der Absicht, solche Stoffe zu verwenden. § 13 der Grenzwerteverordnung spricht von der erstmaligen Verwendung. Ob bei späteren Arbeiten mit demselben Stoff neu zu melden ist, ist `offen`.
* **Letzter Tag der Meldung:** Das Modell zählt 30 volle Tage zurück. Wann die Meldung ankommen muss, sagt § 42 nicht. Besser früher melden.

## Nicht modelliert

* @nicht-modelliert 10008910/p41/abs1: allgemeine Pflicht, Arbeitsstoffe zu prüfen.
* @nicht-modelliert 10008910/p41/abs2: Eigenschaften ermitteln und im Zweifel beim Hersteller nachfragen.
* @nicht-modelliert 10008910/p42/abs4: Entscheidung der Behörde im Zweifelsfall.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 41, 42 ASchG: auf das Etikett verlassen, gefährliche Stoffe ersetzen, Meldung an das Arbeitsinspektorat 30 Tage vorher | `harmloserer_stoff_geht_vor`, `keime_dreissig_tage_vorher_melden`, `etikett_genuegt`

namespace AustrianLawLean.ASchG.ArbeitsstoffeErsetzen

open Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)
open Arbeitsstoffe (Risikogruppe)

/-- Stoffe, für die §§ 42 bis 44 und 47 unterschiedliche Regeln haben. -/
inductive Stoffart where
  /-- Eindeutig krebserzeugend (Kategorie 1A oder 1B). -/
  | krebserzeugend
  /-- Verdacht auf krebserzeugende Wirkung (Kategorie 2). -/
  | krebsverdacht
  | erbgutveraendernd
  | fortpflanzungsgefaehrdend
  | biologisch (g : Risikogruppe)
  /-- Anderer gefährlicher Arbeitsstoff. -/
  | andererGefaehrlicher
  deriving DecidableEq, Repr

/-- § 42 Abs 1 mit § 11 der Grenzwerteverordnung: Gehört der Stoff zu denen mit strengen Regeln? -/
def streng : Stoffart → Bool
  | .krebserzeugend | .erbgutveraendernd | .fortpflanzungsgefaehrdend => true
  | .biologisch g => g != .eins
  | .krebsverdacht | .andererGefaehrlicher => false

/-- § 41 Abs 4: Was darf der Betrieb bei einem gekauften Stoff annehmen? -/
inductive Annahme where
  /-- Die Angaben auf dem Etikett stimmen und sind vollständig. -/
  | etikettStimmt
  /-- Der Stoff muss nicht gekennzeichnet sein. -/
  | keineKennzeichnungspflicht
  /-- Nichts: Der Betrieb weiß etwas anderes. -/
  | nichts
  deriving DecidableEq, Repr

/-- § 41 Abs 4: Annahme beim Kauf. `gekennzeichnet`: nach den genannten Gesetzen gekennzeichnet oder deklariert.
    * @key 10008910/p41/abs4 -/
def annahmeBeimKauf (gekennzeichnet weissAnderes : Bool) : Annahme :=
  if weissAnderes then .nichts else if gekennzeichnet then .etikettStimmt else .keineKennzeichnungspflicht

/-- Anlass für eine neue Ermittlung. -/
inductive Anlass where
  /-- Der übliche regelmäßige Abstand ist um. -/
  | regelmaessig
  | bedingungenGeaendert
  /-- Gesundheitsbeschwerden, die von der Arbeit kommen können. -/
  | beschwerden
  | keiner
  deriving DecidableEq, Repr

/-- § 41 Abs 5 und 6: Muss neu ermittelt werden, wie stark die Beschäftigten dem Stoff ausgesetzt sind? Bei Explosions- und Brandgefahr zählen Beschwerden nicht als Anlass.
    * @key 10008910/p41/abs5
    * @key 10008910/p41/abs6 -/
def neuErmitteln (gesundheitsgefaehrdendOderBiologisch : Bool) : Anlass → Bool
  | .keiner => false
  | .beschwerden => gesundheitsgefaehrdendOderBiologisch
  | _ => true

/-- § 42 Abs 1 bis 3: Ist der Stoff oder das gefährliche Verfahren verboten, weil es eine bessere Möglichkeit gibt? `gleichwertigerErsatz`: Mit einem ungefährlichen oder weniger gefährlichen Stoff oder Verfahren ist ein gleichwertiges Ergebnis erreichbar. `aufwandVertretbar`: zählt nur bei Stoffen ohne strenge Regeln.
    * @key 10008910/p42/abs1
    * @key 10008910/p42/abs2
    * @key 10008910/p42/abs3 -/
def verbotenWegenErsatz (s : Stoffart) (gleichwertigerErsatz aufwandVertretbar : Wertung) : Wertung :=
  if streng s then gleichwertigerErsatz else Wertung.und gleichwertigerErsatz aufwandVertretbar

/-- Wann dem Arbeitsinspektorat zu melden ist. -/
inductive Meldung where
  | keine
  /-- Schriftlich vor dem Beginn. -/
  | vorBeginn
  /-- Schriftlich mindestens 30 Tage vor dem Beginn. -/
  | dreissigTageVorher
  /-- Offen, ob eine Meldung nötig ist. -/
  | offen
  deriving DecidableEq, Repr

/-- § 42 Abs 5 und 6 Satz 1: Welche Meldung ist vor der Verwendung nötig? `beabsichtigt`: Der Zweck der Arbeit ist die Verwendung des biologischen Stoffs, etwa in einem Forschungslabor. Klinische und allgemein diagnostische Labors zählen nicht dazu. `erstmals`: Der Betrieb verwendet diesen Stoff zum ersten Mal. Wann danach neu zu melden ist, steht bei `neuMelden`.
    * @key 10008910/p42/abs5
    * @key 10008910/p42/abs6/satz1 -/
def meldung (s : Stoffart) (beabsichtigt erstmals : Bool) : Meldung :=
  if !streng s then .keine
  else match s with
    | .biologisch _ => if !erstmals then .keine else if beabsichtigt then .dreissigTageVorher else .offen
    | _ => if erstmals then .vorBeginn else .offen

/-- § 42 Abs 6 Satz 1: letzter Tag für die Meldung biologischer Stoffe, wenn die Arbeit an diesem Tag beginnt. -/
def meldenBis (beginn : Datum) : Datum := Datum.ofTag (beginn.toTag - 30)

/-- § 42 Abs 6 Satz 2: Darf der Betrieb nach der Meldung annehmen, dass die Verwendung zulässig ist?
    * @key 10008910/p42/abs6/satz2 -/
def alsZulaessigAnnehmen (gemeldet heute : Datum) (weissAnderes : Bool) : Bool := (gemeldet.plusTage 30).le heute && !weissAnderes

/-- § 42 Abs 6 Satz 3: Ist neu zu melden? `wesentlich`: Arbeitsprozess oder Verfahren wurde wesentlich geändert, und das ist für Sicherheit oder Gesundheit von Bedeutung. `ueberholt`: Dadurch stimmt die alte Meldung nicht mehr.
    * @key 10008910/p42/abs6/satz3 -/
def neuMelden (wesentlich ueberholt : Wertung) : Wertung := Wertung.und wesentlich ueberholt

/-- § 42 Abs 7: Muss die Behörde die Arbeit mit dem Stoff untersagen? `verlangt`: Das Arbeitsinspektorat hat eine schriftliche Begründung verlangt. `begruendet`: Der Betrieb hat begründet, warum kein Ersatz möglich ist. `antrag`: Das Arbeitsinspektorat hat die Untersagung beantragt.
    * @key 10008910/p42/abs7 -/
def untersagen (s : Stoffart) (verlangt begruendet antrag : Bool) : Bool := streng s && verlangt && !begruendet && antrag

/-- § 22 Abs 1 und 4 der Grenzwerteverordnung: Sind Arbeiten, bei denen Beschäftigte Asbeststaub ausgesetzt sein können, vor Beginn zu melden? `seltenUndGering`: Sie sind dem Staub nur gelegentlich und in geringer Höhe ausgesetzt. `grenzwertEingehalten`: Nach der Gefahrenermittlung wird der TRK-Wert nicht überschritten. `genannteArbeit`: eine der vier Arbeiten des Abs 4, etwa kurze Wartung an nicht brüchigem Material oder Entfernen unbeschädigter Platten, in denen der Asbest fest gebunden ist, ohne sie zu beschädigen. -/
def asbestMelden (seltenUndGering grenzwertEingehalten genannteArbeit : Wertung) : Wertung :=
  (Wertung.und seltenUndGering (Wertung.und grenzwertEingehalten genannteArbeit)).nicht

/-- § 22 Abs 2 der Grenzwerteverordnung: Ist eine Asbestarbeit neu zu melden, weil sich die Bedingungen ändern? `meldepflichtig`: Die Arbeit ist nach der Änderung zu melden (`asbestMelden`). `deutlichMehrStaub`: Die Beschäftigten können dadurch erheblich mehr Asbeststaub ausgesetzt sein. -/
def asbestNeuMelden (meldepflichtig deutlichMehrStaub : Wertung) : Wertung := Wertung.und meldepflichtig deutlichMehrStaub

/-- § 11 Abs 4 der Verordnung biologische Arbeitsstoffe: Ist ein Zwischenfall dem Arbeitsinspektorat zu melden? `deutlichMehrKontakt`: Beschäftigte waren dem biologischen Stoff dadurch beträchtlich stärker ausgesetzt. -/
def zwischenfallMelden (g : Risikogruppe) (deutlichMehrKontakt : Wertung) : Wertung :=
  if g = .drei ∨ g = .vier then deutlichMehrKontakt else .nein

/-- § 12 der Grenzwerteverordnung: Gilt für einen der vier dort genannten Stoffe das völlige Verbot? `promille`: Gehalt in der Zubereitung in vollen Promille des Gewichts, abgerundet. Gilt es nicht, bleiben alle anderen Regeln aufrecht, etwa die Pflicht zum Ersatz (§ 42). -/
def voelligVerboten (promille : Nat) : Bool := 1 ≤ promille

/-- **Etikett:** Es genügt, solange der Betrieb nichts anderes weiß. Fehlt es, darf er annehmen, dass keines nötig ist. -/
theorem etikett_genuegt :
    annahmeBeimKauf true false = .etikettStimmt ∧ annahmeBeimKauf false false = .keineKennzeichnungspflicht ∧ annahmeBeimKauf true true = .nichts ∧ annahmeBeimKauf false true = .nichts := by decide

/-- **Beschwerden:** Hustet jemand wegen eines Stoffs, ist neu zu ermitteln, wie stark er wirkt. Bei reiner Brandgefahr nur regelmäßig und bei Änderungen. -/
theorem beschwerden_neu_ermitteln :
    neuErmitteln true .beschwerden = true ∧ neuErmitteln false .beschwerden = false ∧ neuErmitteln false .bedingungenGeaendert = true ∧ neuErmitteln true .regelmaessig = true ∧ neuErmitteln true .keiner = false := by decide

/-- **Harmloserer Stoff geht vor:** Ein krebserzeugender Stoff ist verboten, wenn es gleichwertigen Ersatz gibt, egal was das kostet. Bei Lack oder Reiniger nur, wenn der Aufwand vertretbar ist. -/
theorem harmloserer_stoff_geht_vor :
    verbotenWegenErsatz .krebserzeugend .ja .nein = .ja ∧ verbotenWegenErsatz .krebserzeugend .nein .ja = .nein ∧ verbotenWegenErsatz .andererGefaehrlicher .ja .nein = .nein ∧
    verbotenWegenErsatz .andererGefaehrlicher .ja .ja = .ja ∧ verbotenWegenErsatz .andererGefaehrlicher .nein .ja = .nein ∧ verbotenWegenErsatz .krebsverdacht .ja .nein = .nein := by decide

/-- **Krebserzeugende Stoffe melden:** Das muss vor dem Beginn geschehen. Bei bloßem Verdacht ist keine Meldung nötig. Ob eine spätere Verwendung desselben Stoffs neu zu melden ist, ist offen. -/
theorem krebserzeugend_vor_beginn_melden :
    meldung .krebserzeugend true true = .vorBeginn ∧ meldung .erbgutveraendernd false true = .vorBeginn ∧ meldung .fortpflanzungsgefaehrdend true true = .vorBeginn ∧ meldung .krebserzeugend true false = .offen ∧
    meldung .krebsverdacht true true = .keine ∧ meldung .andererGefaehrlicher true true = .keine := by decide

/-- **Keime melden:** Für ein Forschungslabor sind es mindestens 30 Tage vorher. Beginnt die Arbeit am 1. März 2027, ist spätestens am 30. Jänner 2027 zu melden. Ohne Absicht ist die Pflicht offen. Wer denselben Keim später wieder verwendet, muss nicht noch einmal 30 Tage warten. -/
theorem keime_dreissig_tage_vorher_melden :
    meldung (.biologisch .zwei) true true = .dreissigTageVorher ∧ meldung (.biologisch .vier) true true = .dreissigTageVorher ∧ meldung (.biologisch .drei) false true = .offen ∧ meldung (.biologisch .zwei) true false = .keine ∧ meldung (.biologisch .eins) true true = .keine ∧
    meldenBis ⟨2027, 3, 1⟩ = ⟨2027, 1, 30⟩ ∧ alsZulaessigAnnehmen ⟨2027, 1, 30⟩ ⟨2027, 3, 1⟩ false = true ∧ alsZulaessigAnnehmen ⟨2027, 1, 30⟩ ⟨2027, 2, 28⟩ false = false ∧ alsZulaessigAnnehmen ⟨2027, 1, 30⟩ ⟨2027, 3, 1⟩ true = false := by decide +kernel

/-- **Asbest melden:** Das ist die Regel. Die Ausnahme gilt nur, wenn alle drei Bedingungen erfüllt sind. -/
theorem asbest_vor_beginn_melden :
    asbestMelden .nein .ja .ja = .ja ∧ asbestMelden .ja .nein .ja = .ja ∧ asbestMelden .ja .ja .nein = .ja ∧ asbestMelden .ja .ja .ja = .nein ∧ asbestMelden .ja .offen .ja = .offen := by decide

/-- **Asbest neu melden:** wenn sich die Arbeit so ändert, dass deutlich mehr Staub entstehen kann. -/
theorem asbest_bei_mehr_staub_neu_melden : asbestNeuMelden .ja .ja = .ja ∧ asbestNeuMelden .ja .nein = .nein ∧ asbestNeuMelden .nein .ja = .nein := by decide

/-- **Zwischenfall mit gefährlichen Keimen:** Er ist zu melden, wenn Beschäftigte den Keimen der Gruppen 3 oder 4 deutlich stärker ausgesetzt waren. -/
theorem zwischenfall_mit_keimen_melden :
    zwischenfallMelden .drei .ja = .ja ∧ zwischenfallMelden .vier .ja = .ja ∧ zwischenfallMelden .vier .nein = .nein ∧ zwischenfallMelden .zwei .ja = .nein ∧ zwischenfallMelden .eins .ja = .nein := by decide

/-- **Neue Meldung:** nur wenn die Änderung für die Sicherheit wichtig ist und die alte Meldung nicht mehr stimmt. -/
theorem neue_meldung_bei_aenderung : neuMelden .ja .ja = .ja ∧ neuMelden .ja .nein = .nein ∧ neuMelden .nein .ja = .nein := by decide

/-- **Untersagen:** Kann der Betrieb nicht begründen, warum er keinen Ersatz nimmt, ist die Arbeit auf Antrag zu untersagen. -/
theorem ohne_begruendung_untersagt :
    untersagen .krebserzeugend true false true = true ∧ untersagen .krebserzeugend true true true = false ∧ untersagen .krebserzeugend false false true = false ∧ untersagen .krebserzeugend true false false = false ∧ untersagen .andererGefaehrlicher true false true = false := by decide

/-- **Vier Stoffe sind völlig verboten:** Das gilt ab 0,1 Prozent. Darunter ist Benzidin trotzdem verboten, wenn es gleichwertigen Ersatz gibt. -/
theorem benzidin_verboten : voelligVerboten 1 = true ∧ voelligVerboten 0 = false ∧ verbotenWegenErsatz .krebserzeugend .ja .nein = .ja := by decide

end AustrianLawLean.ASchG.ArbeitsstoffeErsetzen
