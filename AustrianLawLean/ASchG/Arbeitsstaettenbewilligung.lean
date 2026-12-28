import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Bewilligung für Arbeitsstätten und zuständige Behörde (§§ 92, 93, 99, 101, 117 ASchG)

Fassung: RIS, ArbeitnehmerInnenschutzgesetz (Gesetzesnummer `10008910`), geltende Fassung am 28. Dezember 2026. § 92 (`NOR12113635`), § 93 (`NOR40144446`), § 99 (`NOR40196063`), § 101 (`NOR40144407`), § 117 (`NOR40144456`).
Dazu aus der Verordnung über die Betriebsbewilligung nach dem Arbeitnehmerschutzgesetz (BGBl. Nr. 116/1976): § 2 (`NOR12097879`), § 3 (`NOR12097880`).

* **Die meisten Betriebe brauchen keine eigene Bewilligung nach dem ASchG.** Nötig ist sie nur für bestimmte Anlagen, die eine Liste aus 1976 aufzählt, etwa Schlachthöfe, Krankenanstalten oder Theater mit maschineller Bühne.
* **Prüft schon eine andere Behörde mit, entfällt sie.** Das gilt für zehn Verfahren, vor allem für die gewerbliche Betriebsanlage. Dort wird der Schutz der Beschäftigten mitgeprüft.
* **Nach fünf Jahren ohne Betrieb ist die Bewilligung weg.** Die Behörde kann die Frist auf Antrag auf sieben Jahre verlängern. Ein neuer Arbeitgeber darf die Bewilligung weiter nutzen.
* **Seit wann:** § 92 gilt in dieser Fassung seit 1. Jänner 1997, § 101 seit 29. Dezember 2012, §§ 93 und 117 seit 1. Jänner 2013, § 99 seit 1. August 2017. Frühere Zeiten sind nicht geprüft.

## Rechtsprechung

Gesucht am 28. Dezember 2026 (nur Rechtssätze): VwGH, OGH und VfGH zu `ASchG §92`, `§93`, `§99`, `§101` und `§117`. Zu § 92 gab es keinen Treffer.

* **VwGH 19. 6. 2024, Ra 2023/03/0140:** Braucht ein Vorhaben nach dem Eisenbahngesetz keine Genehmigung, gibt es auch kein Verfahren nach § 93 Abs 1 Z 4, in dem das Arbeitsinspektorat mitwirkt.

## Zweifel

* **Sehr gefährliche Betriebe, die nicht auf der Liste stehen:** § 92 Abs 1 verlangt die Bewilligung allgemein bei besonderer Gefahr. § 117 lässt aber bis zu einer neuen Verordnung die alte Liste gelten. Ob daneben § 92 Abs 1 allein genügt, ist `offen`.
* **Betriebe mit gesundheitsgefährdenden Tätigkeiten:** Die Liste verweist auf eine Verordnung aus 1974 (BGBl. Nr. 39/1974). Ob der Verweis heute noch etwas bewirkt, ist `offen`.
* **Gefährliche Betriebe aus der Zeit vor 1973:** Die Ausnahme in § 117 Abs 2 Z 2 gilt nur für Betriebe auf der Liste. Für andere bleibt es deshalb `offen`, auch wenn sie schon 1973 liefen.
* **Genehmigung in einem anderen Verfahren:** § 93 sagt nur, wann die Behörde nicht genehmigen und eine Änderung nicht zur Kenntnis nehmen darf. Ob sie es sonst muss, regelt das andere Gesetz, das Ergebnis ist dann `offen`.
* **Verlängerung auf sieben Jahre:** Das Gesetz spricht nur von „diese Frist“. Ob die Verlängerung auch für eine Unterbrechung des Betriebs gilt, ist `offen`.
* **Beginn der fünf Jahre:** Das Gesetz sagt „nach erteilter Bewilligung“. Ob der Tag der Zustellung zählt oder der Tag, an dem niemand mehr dagegen vorgehen kann, bleibt eine Eingabe.
* **Stromerzeugung:** § 99 Z 5 nennt noch das ElWOG 2010, das seit 24. Dezember 2025 vom ElWG abgelöst ist. Das Modell wendet die Regel auf die Landesgesetze zum ElWG genauso an.

## Nicht modelliert

* @nicht-modelliert 10008910/p101: Ermächtigungen für Verordnungen. Die Meldung von Bauarbeiten steht in `Meldungen`.
* @nicht-modelliert 10008910/p117/abs4: Vorgabe für eine künftige Verordnung.
* @nicht-modelliert 10008374/p2/abs1: § 117 Abs 1 ASchG lässt nur § 2 Abs 3 und § 3 Abs 2 der Verordnung als Gesetz weitergelten.
* @nicht-modelliert 10008374/p2/abs2: wie oben, gilt nicht als Gesetz weiter.
* @nicht-modelliert 10008374/p2/abs4: wie oben, gilt nicht als Gesetz weiter.
* @nicht-modelliert 10008374/p2/abs5: wie oben, gilt nicht als Gesetz weiter.
* @nicht-modelliert 10008374/p2/abs6: wie oben, gilt nicht als Gesetz weiter.
* @nicht-modelliert 10008374/p2/abs7: wie oben, gilt nicht als Gesetz weiter.
* @nicht-modelliert 10008374/p2/abs8: wie oben, gilt nicht als Gesetz weiter.
* @nicht-modelliert 10008374/p3/abs1: wie oben, gilt nicht als Gesetz weiter.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 92, 93, 99, 117 ASchG: Wer braucht eine Arbeitsstättenbewilligung, wann erlischt sie, welche Behörde ist zuständig | `buero_braucht_keine_bewilligung`, `gewerbeanlage_ohne_eigene_bewilligung`, `bewilligung_erlischt_nach_fuenf_jahren`

namespace AustrianLawLean.ASchG.Arbeitsstaettenbewilligung

open Grundlagen Grundlagen.Wertung Grundlagen.Wertung.Wertung

/-- Die Liste aus § 2 Abs 3 der Verordnung BGBl. Nr. 116/1976 und alles andere. -/
inductive Betrieb where
  /-- Stromerzeugung mit so vielen Kilowatt installierter Leistung. -/
  | stromerzeugung (kilowatt : Nat)
  /-- Umspann- oder Schaltanlage: Kilovoltampere und Nennspannung in Kilovolt. -/
  | umspannanlage (kilovoltampere kilovolt : Nat)
  | schlachthof
  | muellverbrennung
  | tierkoerperverwertung
  /-- Badeanstalt: mit Wärmepumpen, mit gesundheitsschädlichen Stoffen zur Entkeimung. -/
  | badeanstalt (waermepumpen schaedlicheEntkeimung : Bool)
  /-- Sportanlage, mit oder ohne Kunsteisbahn. -/
  | sportanlage (kunsteisbahn : Bool)
  /-- Studio einer Rundfunk- oder Fernsehanstalt, mit oder ohne besondere Einrichtungen wie Filmentwicklung oder Werkstätten. -/
  | rundfunkstudio (besondereEinrichtungen : Bool)
  | grosssender
  /-- Theater, mit oder ohne maschinelle Bühne. -/
  | theater (maschinelleBuehne : Bool)
  | theaterwerkstatt
  | filmatelier
  /-- Garage, in der auch gearbeitet wird, mit der Tiefe der Stellplätze unter dem Gelände in Zentimetern. -/
  | garageAlsArbeitsraum (tiefeCm : Nat)
  | krankenanstalt
  /-- Fällt unter die Verordnung BGBl. Nr. 39/1974 über die gesundheitliche Eignung. -/
  | eignungsverordnung1974
  /-- Alles andere. `besondereGefahr`: Einrichtungen, Arbeitsmittel, Arbeitsstoffe oder Verfahren gefährden die Beschäftigten in besonderem Maß. -/
  | anderer (besondereGefahr : Bool)
  deriving DecidableEq, Repr

/-- § 2 Abs 3 der Verordnung und § 92 Abs 1: Ist der Betrieb seiner Art nach bewilligungspflichtig?
    * @key 10008910/p92/abs1
    * @key 10008910/p117/abs1
    * @key 10008374/p2/abs3 -/
def aufDerListe : Betrieb → Wertung
  | .stromerzeugung kw => ofBool (10000 < kw)
  | .umspannanlage kva kv => ofBool (50000 < kva && 110 ≤ kv)
  | .badeanstalt w e => ofBool (w || e)
  | .sportanlage k => ofBool k
  | .rundfunkstudio b => ofBool b
  | .theater m => ofBool m
  | .garageAlsArbeitsraum t => ofBool (500 < t)
  | .schlachthof | .muellverbrennung | .tierkoerperverwertung | .grosssender | .theaterwerkstatt | .filmatelier | .krankenanstalt => .ja
  | .eignungsverordnung1974 => .offen
  | .anderer g => if g then .offen else .nein

/-- Andere Genehmigungen, die der Betrieb braucht. -/
inductive Verfahren where
  /-- Genehmigung der Betriebsanlage nach der Gewerbeordnung. -/
  | gewerbeordnung
  | mineralrohstoffgesetz
  | apothekengesetz
  | eisenbahngesetz
  | schifffahrtsgesetz
  | baederhygienegesetz
  | abfallwirtschaftsgesetz
  | luftfahrtgesetz
  | sprengmittelgesetz
  | seilbahngesetz
  /-- Etwa die Baubewilligung nach der Bauordnung eines Landes. -/
  | anderes
  deriving DecidableEq, Repr

/-- § 93 Abs 1: Prüft die Behörde in diesem Verfahren den Schutz der Beschäftigten mit?
    * @key 10008910/p93/abs1 -/
def prueftMit : Verfahren → Bool
  | .anderes => false
  | .gewerbeordnung | .mineralrohstoffgesetz | .apothekengesetz | .eisenbahngesetz | .schifffahrtsgesetz | .baederhygienegesetz | .abfallwirtschaftsgesetz | .luftfahrtgesetz | .sprengmittelgesetz | .seilbahngesetz => true

/-- § 93 Abs 6 und § 117 Abs 2: Braucht der Betrieb eine eigene Arbeitsstättenbewilligung? `verfahren`: Genehmigungen, die er sonst braucht. `schon1973`: Er wurde schon am 1. Jänner 1973 betrieben. Diese Ausnahme gilt nur für Betriebe auf der Liste. Ist offen, ob er darunter fällt, bleibt auch das Ergebnis `offen`.
    * @key 10008910/p93/abs6
    * @key 10008910/p117/abs2 -/
def bewilligungNoetig (b : Betrieb) (verfahren : List Verfahren) (schon1973 : Bool) : Wertung :=
  if verfahren.any prueftMit then .nein
  else match aufDerListe b with
    | .ja => ofBool (!schon1973)
    | .nein => .nein
    | .offen => .offen

/-- Welche Bewilligung der Betrieb hat. -/
inductive Bewilligung where
  | keine
  | nach92
  /-- Alte Bewilligung nach § 27 Abs 1 des Arbeitnehmerschutzgesetzes (ANSchG). -/
  | nachAltemGesetz
  deriving DecidableEq, Repr

/-- § 92 Abs 1 und § 117 Abs 3 Satz 1: Darf die Arbeitsstätte betrieben werden, was diese Bewilligung angeht?
    * @key 10008910/p117/abs3/satz1 -/
def darfBetreiben (noetig : Wertung) : Bewilligung → Wertung
  | .keine => nicht noetig
  | .nach92 | .nachAltemGesetz => .ja

/-- § 92 Abs 5 Satz 1, § 117 Abs 2 letzter Satz und Abs 3 Satz 2: Braucht eine Änderung eine Bewilligung? `mehrOderAndereGefahr`: Die Gefahr wird größer oder es kommt eine andere dazu. `sonstNoetig`: Der Schutz der Beschäftigten verlangt es aus einem anderen Grund.
    * @key 10008910/p92/abs5
    * @key 10008910/p117/abs3/satz2 -/
def aenderungBewilligen (mehrOderAndereGefahr : Bool) (sonstNoetig : Wertung) : Wertung :=
  oder (ofBool mehrOderAndereGefahr) sonstNoetig

/-- § 92 Abs 2 Satz 1: Ist die Arbeitsstättenbewilligung auf Antrag zu erteilen?
    * @key 10008910/p92/abs2/satz1 -/
def erteilen (entsprichtVorschriften gefahrenVermiedenNotfallsMitAuflagen : Wertung) : Wertung :=
  und entsprichtVorschriften gefahrenVermiedenNotfallsMitAuflagen

/-- § 93 Abs 2, 3 und 5: Darf die Behörde in einem Verfahren nach § 93 Abs 1 die Anlage oder ihre Änderung genehmigen, was den Schutz der Beschäftigten angeht? „Nur, wenn“: Fehlt eine Voraussetzung, ist es verboten. Sonst entscheidet das andere Gesetz, das Ergebnis ist `offen`.
    * @key 10008910/p93/abs2/satz2
    * @key 10008910/p93/abs3/satz1
    * @key 10008910/p93/abs5 -/
def imAnderenVerfahrenGenehmigen (entsprichtVorschriften gefahrenVermiedenNotfallsMitAuflagen : Wertung) : Wertung :=
  if erteilen entsprichtVorschriften gefahrenVermiedenNotfallsMitAuflagen = .nein then .nein else .offen

/-- § 92 Abs 2 Satz 2: Muss die Behörde Auflagen vorschreiben? `mehrAlsVorschrift`: Der Einzelfall verlangt mehr als Gesetz und Verordnungen. `anpassung`: Die Vorschriften müssen für den Einzelfall genauer gefasst oder angepasst werden.
    * @key 10008910/p92/abs2/satz2
    * @key 10008910/p92/abs2/z1
    * @key 10008910/p92/abs2/z2
    * @key 10008910/p93/abs2/satz3 -/
def auflagenNoetig (mehrAlsVorschrift anpassung : Wertung) : Wertung := oder mehrAlsVorschrift anpassung

/-- § 92 Abs 7 Satz 2 und § 93 Abs 4: Muss die Behörde eine Auflage aufheben oder ändern?
    * @key 10008910/p92/abs7/satz2
    * @key 10008910/p93/abs4 -/
def auflageAendern (antragDesArbeitgebers : Bool) (nochNoetig : Wertung) : Wertung :=
  und (ofBool antragDesArbeitgebers) (nicht nochNoetig)

/-- § 93 Abs 3 Satz 2: Darf die Behörde eine Änderung, die nur anzuzeigen ist, mit Bescheid zur Kenntnis nehmen? Bei einem Nachteil für die Beschäftigten nicht. Sonst entscheidet das andere Gesetz, das Ergebnis ist `offen`.
    * @key 10008910/p93/abs3/satz2 -/
def anzeigeZurKenntnis (nachteilFuerBeschaeftigte : Wertung) : Wertung := if nachteilFuerBeschaeftigte = .ja then .nein else .offen

/-- Was dem Antrag beiliegt. -/
structure Antrag where
  /-- Beschreibung samt Verzeichnis der Arbeitsmittel. -/
  beschreibung : Bool
  /-- Pläne und Skizzen, etwa über Räume, Ausgänge und Fluchtwege. -/
  plaene : Bool
  /-- Alles Weitere, das die Behörde zur Beurteilung braucht. -/
  sonstigeUnterlagen : Bool
  /-- Die Sicherheits- und Gesundheitsschutzdokumente lassen sich schon erstellen. -/
  dokumenteSchonMoeglich : Bool
  dokumente : Bool
  ausfertigungen : Nat
  deriving DecidableEq, Repr

/-- § 92 Abs 3, § 93 Abs 2 Satz 1 und § 3 Abs 2 der Verordnung: Ist der Antrag vollständig?
    * @key 10008910/p92/abs3
    * @key 10008910/p93/abs2/satz1
    * @key 10008374/p3/abs2 -/
def vollstaendig (a : Antrag) : Bool :=
  a.beschreibung && a.plaene && a.sonstigeUnterlagen && (a.dokumente || !a.dokumenteSchonMoeglich) && 3 ≤ a.ausfertigungen

/-- Eine erteilte Bewilligung und was danach geschah. -/
structure Verlauf where
  erteilt : Datum
  /-- Tag, an dem der Betrieb begonnen hat. -/
  begonnen : Option Datum
  /-- Tag, seit dem der Betrieb unterbrochen ist. -/
  unterbrochenSeit : Option Datum
  /-- Die Behörde hat die Frist auf sieben Jahre verlängert. -/
  verlaengert : Bool
  /-- Der Betrieb hat inzwischen einen anderen Arbeitgeber. -/
  neuerArbeitgeber : Bool
  deriving DecidableEq, Repr

/-- § 92 Abs 4 und Abs 7 Satz 1: Ist die Bewilligung am Tag `heute` erloschen? Eine frühere, schon beendete Unterbrechung prüft die Funktion nicht.
    * @key 10008910/p92/abs4/satz1
    * @key 10008910/p92/abs4/satz2
    * @key 10008910/p92/abs7/satz1 -/
def erloschen (v : Verlauf) (heute : Datum) : Wertung :=
  let bis := v.erteilt.plusJahre (if v.verlaengert then 7 else 5)
  let zuSpaet := match v.begonnen with
    | some b => bis.lt b
    | none => bis.lt heute
  let unterbrochen : Wertung := match v.unterbrochenSeit with
    | none => .nein
    | some u => if (u.plusJahre 7).lt heute then .ja else if (u.plusJahre 5).lt heute then (if v.verlaengert then .offen else .ja) else .nein
  oder (ofBool zuSpaet) unterbrochen

/-- Wer eine Feststellung verlangt. -/
inductive Antragsteller where
  | arbeitgeber
  | arbeitsinspektorat
  /-- Jemand anderer, etwa der Betriebsrat oder ein Nachbar. -/
  | anderer
  deriving DecidableEq, Repr

/-- § 92 Abs 6: Muss die Behörde feststellen, ob eine Bewilligung nötig ist? Zu Anträgen anderer sagt der Absatz nichts.
    * @key 10008910/p92/abs6 -/
def feststellen (zweifel : Bool) : Antragsteller → Wertung
  | .arbeitgeber | .arbeitsinspektorat => ofBool zweifel
  | .anderer => if zweifel then .offen else .nein

/-- Welcher Fall für die Zuständigkeit vorliegt. -/
inductive Fall where
  /-- Tätigkeit nach der Gewerbeordnung. `anlageGenehmigungspflichtig`: Die Betriebsanlage braucht eine Genehmigung. -/
  | gewerbe (anlageGenehmigungspflichtig : Bool)
  /-- Arbeitsstätte in einem der Verfahren nach § 93 Abs 1 Z 2 bis 10. -/
  | verfahrenZ2bis10
  /-- Krankenanstalt. `landesregierung`: Sie braucht nach Landesrecht eine Genehmigung der Landesregierung. -/
  | krankenanstalt (landesregierung : Bool)
  /-- Theater, Kino oder andere Veranstaltungsstätte. -/
  | veranstaltungsstaette (landesregierung : Bool)
  | stromerzeugung (landesregierung : Bool)
  /-- Tätigkeit nach dem Mineralrohstoffgesetz. -/
  | bergbau
  | anderer
  deriving DecidableEq, Repr

/-- Die zuständige Behörde nach § 99. -/
inductive Behoerde where
  /-- Die Behörde, die in erster Instanz auch die Anlage genehmigt. -/
  | genehmigungsbehoerde
  | bezirksverwaltungsbehoerde
  | landeshauptmann
  /-- Die nach dem Mineralrohstoffgesetz zuständige Behörde. -/
  | bergbaubehoerde
  deriving DecidableEq, Repr

/-- § 99: Welche Behörde ist zuständig?
    * @key 10008910/p99 -/
def zustaendig : Fall → Behoerde
  | .gewerbe true | .verfahrenZ2bis10 => .genehmigungsbehoerde
  | .krankenanstalt true | .veranstaltungsstaette true | .stromerzeugung true => .landeshauptmann
  | .bergbau => .bergbaubehoerde
  | .gewerbe false | .krankenanstalt false | .veranstaltungsstaette false | .stromerzeugung false | .anderer => .bezirksverwaltungsbehoerde

/-- **Büro oder Geschäft:** Ohne besondere Gefahr ist keine Arbeitsstättenbewilligung nötig. Bei besonderer Gefahr außerhalb der Liste ist es offen. -/
theorem buero_braucht_keine_bewilligung :
    bewilligungNoetig (.anderer false) [] false = .nein ∧ bewilligungNoetig (.anderer true) [] false = .offen ∧ bewilligungNoetig .eignungsverordnung1974 [] false = .offen := by decide

/-- **Auf der Liste:** Schlachthof, Müllverbrennung, Tierkörperverwertung, Großsender, Theaterwerkstatt, Filmatelier und Krankenanstalt brauchen immer eine, wenn keine andere Behörde mitprüft. -/
theorem liste_braucht_bewilligung :
    [Betrieb.schlachthof, .muellverbrennung, .tierkoerperverwertung, .grosssender, .theaterwerkstatt, .filmatelier, .krankenanstalt].all (fun b => bewilligungNoetig b [] false == .ja) = true := by decide

/-- **Auf der Liste nur unter Bedingungen:** Strom ab mehr als 10 Megawatt, Umspannwerke ab mehr als 50 Megavoltampere und ab 110 Kilovolt, Garagen ab mehr als fünf Metern Tiefe. -/
theorem liste_mit_schwellen :
    aufDerListe (.stromerzeugung 10000) = .nein ∧ aufDerListe (.stromerzeugung 10001) = .ja ∧
    aufDerListe (.umspannanlage 50001 110) = .ja ∧ aufDerListe (.umspannanlage 50000 110) = .nein ∧ aufDerListe (.umspannanlage 50001 109) = .nein ∧
    aufDerListe (.garageAlsArbeitsraum 500) = .nein ∧ aufDerListe (.garageAlsArbeitsraum 501) = .ja ∧
    aufDerListe (.badeanstalt false false) = .nein ∧ aufDerListe (.badeanstalt true false) = .ja ∧ aufDerListe (.badeanstalt false true) = .ja ∧
    aufDerListe (.sportanlage true) = .ja ∧ aufDerListe (.sportanlage false) = .nein ∧ aufDerListe (.theater true) = .ja ∧ aufDerListe (.theater false) = .nein ∧
    aufDerListe (.rundfunkstudio true) = .ja ∧ aufDerListe (.rundfunkstudio false) = .nein := by decide

/-- **Betriebsanlage nach der Gewerbeordnung:** Dort wird der Schutz der Beschäftigten mitgeprüft, eine eigene Bewilligung entfällt. Eine Baubewilligung allein ersetzt sie nicht. -/
theorem gewerbeanlage_ohne_eigene_bewilligung :
    bewilligungNoetig .schlachthof [.gewerbeordnung] false = .nein ∧ bewilligungNoetig .schlachthof [.anderes] false = .ja ∧ bewilligungNoetig .schlachthof [.anderes, .gewerbeordnung] false = .nein := by decide

/-- **Alle zehn Verfahren:** Jedes davon ersetzt die eigene Bewilligung. -/
theorem zehn_verfahren_pruefen_mit :
    [Verfahren.gewerbeordnung, .mineralrohstoffgesetz, .apothekengesetz, .eisenbahngesetz, .schifffahrtsgesetz, .baederhygienegesetz, .abfallwirtschaftsgesetz, .luftfahrtgesetz, .sprengmittelgesetz, .seilbahngesetz].all prueftMit = true ∧
    prueftMit .anderes = false := by decide

/-- **Betrieb aus der Zeit vor 1973:** Er braucht keine Bewilligung, größere Änderungen aber schon. -/
theorem alter_betrieb_ohne_bewilligung :
    bewilligungNoetig .theaterwerkstatt [] true = .nein ∧ aenderungBewilligen true .nein = .ja ∧ aenderungBewilligen false .nein = .nein ∧ aenderungBewilligen false .ja = .ja := by decide

/-- **Gefährlicher Betrieb außerhalb der Liste, seit vor 1973:** Die Ausnahme für alte Betriebe gilt nur für die Liste. Es bleibt offen, außer eine andere Behörde prüft mit. -/
theorem alter_betrieb_ausserhalb_der_liste_offen :
    bewilligungNoetig (.anderer true) [] true = .offen ∧ bewilligungNoetig .eignungsverordnung1974 [] true = .offen ∧ bewilligungNoetig (.anderer true) [.gewerbeordnung] true = .nein ∧ bewilligungNoetig (.anderer true) [.gewerbeordnung] false = .nein ∧ bewilligungNoetig (.anderer false) [] true = .nein := by decide

/-- **Ohne nötige Bewilligung verboten:** Eine alte Bewilligung nach dem früheren Gesetz genügt. -/
theorem ohne_bewilligung_verboten :
    darfBetreiben .ja .keine = .nein ∧ darfBetreiben .ja .nach92 = .ja ∧ darfBetreiben .ja .nachAltemGesetz = .ja ∧ darfBetreiben .nein .keine = .ja ∧ darfBetreiben .offen .keine = .offen := by decide

/-- **Wann die Behörde bewilligen muss:** wenn die Arbeitsstätte den Vorschriften entspricht und die Gefahren vermieden werden, notfalls mit Auflagen. -/
theorem bewilligung_wenn_gefahren_vermieden :
    erteilen .ja .ja = .ja ∧ erteilen .ja .nein = .nein ∧ erteilen .nein .ja = .nein ∧ auflagenNoetig .ja .nein = .ja ∧ auflagenNoetig .nein .ja = .ja ∧ auflagenNoetig .nein .nein = .nein := by decide

/-- **Genehmigung nach einem anderen Gesetz:** Ist der Schutz der Beschäftigten nicht gesichert, darf die Behörde nicht genehmigen. Ist er gesichert, folgt daraus allein noch kein Anspruch. -/
theorem andere_genehmigung_nur_mit_schutz :
    imAnderenVerfahrenGenehmigen .nein .ja = .nein ∧ imAnderenVerfahrenGenehmigen .ja .nein = .nein ∧ imAnderenVerfahrenGenehmigen .ja .ja = .offen ∧ imAnderenVerfahrenGenehmigen .ja .offen = .offen ∧
    anzeigeZurKenntnis .ja = .nein ∧ anzeigeZurKenntnis .nein = .offen ∧ anzeigeZurKenntnis .offen = .offen := by decide

/-- **Auflage nicht mehr nötig:** Auf Antrag des Arbeitgebers muss die Behörde sie aufheben oder ändern. -/
theorem ueberholte_auflage_faellt_auf_antrag : auflageAendern true .nein = .ja ∧ auflageAendern true .ja = .nein ∧ auflageAendern false .nein = .nein := by decide

/-- **Antrag:** Alles in drei Ausfertigungen. Die Schutzdokumente müssen dabei sein, sobald man sie erstellen kann. -/
theorem antrag_dreifach :
    vollstaendig ⟨true, true, true, true, true, 3⟩ = true ∧ vollstaendig ⟨true, true, true, true, true, 2⟩ = false ∧ vollstaendig ⟨true, true, true, true, false, 3⟩ = false ∧ vollstaendig ⟨true, true, true, false, false, 3⟩ = true ∧
    vollstaendig ⟨false, true, true, true, true, 3⟩ = false ∧ vollstaendig ⟨true, false, true, true, true, 3⟩ = false ∧ vollstaendig ⟨true, true, false, true, true, 3⟩ = false := by decide

/-- **Fünf Jahre nicht begonnen:** Eine Bewilligung vom 1. März 2027 gilt bis 1. März 2032, mit Verlängerung bis 1. März 2034. -/
theorem bewilligung_erlischt_nach_fuenf_jahren :
    erloschen ⟨⟨2027, 3, 1⟩, none, none, false, false⟩ ⟨2032, 3, 1⟩ = .nein ∧ erloschen ⟨⟨2027, 3, 1⟩, none, none, false, false⟩ ⟨2032, 3, 2⟩ = .ja ∧
    erloschen ⟨⟨2027, 3, 1⟩, none, none, true, false⟩ ⟨2034, 3, 1⟩ = .nein ∧ erloschen ⟨⟨2027, 3, 1⟩, none, none, true, false⟩ ⟨2034, 3, 2⟩ = .ja ∧
    erloschen ⟨⟨2027, 3, 1⟩, some ⟨2032, 3, 1⟩, none, false, false⟩ ⟨2040, 1, 1⟩ = .nein ∧ erloschen ⟨⟨2027, 3, 1⟩, some ⟨2032, 3, 2⟩, none, false, false⟩ ⟨2040, 1, 1⟩ = .ja := by decide +kernel

/-- **Mehr als fünf Jahre geschlossen:** Dann ist die Bewilligung weg. Ob eine Verlängerung hier hilft, ist offen. Nach sieben Jahren hilft auch sie nicht mehr. -/
theorem lange_unterbrechung_beendet_bewilligung :
    erloschen ⟨⟨2015, 3, 1⟩, some ⟨2016, 1, 1⟩, some ⟨2027, 6, 1⟩, false, false⟩ ⟨2032, 6, 1⟩ = .nein ∧ erloschen ⟨⟨2015, 3, 1⟩, some ⟨2016, 1, 1⟩, some ⟨2027, 6, 1⟩, false, false⟩ ⟨2032, 6, 2⟩ = .ja ∧
    erloschen ⟨⟨2015, 3, 1⟩, some ⟨2016, 1, 1⟩, some ⟨2027, 6, 1⟩, true, false⟩ ⟨2032, 6, 1⟩ = .nein ∧ erloschen ⟨⟨2015, 3, 1⟩, some ⟨2016, 1, 1⟩, some ⟨2027, 6, 1⟩, true, false⟩ ⟨2032, 6, 2⟩ = .offen ∧
    erloschen ⟨⟨2015, 3, 1⟩, some ⟨2016, 1, 1⟩, some ⟨2027, 6, 1⟩, true, false⟩ ⟨2034, 6, 1⟩ = .offen ∧ erloschen ⟨⟨2015, 3, 1⟩, some ⟨2016, 1, 1⟩, some ⟨2027, 6, 1⟩, true, false⟩ ⟨2034, 6, 2⟩ = .ja := by decide +kernel

/-- **Neuer Arbeitgeber:** Ein Wechsel ändert an der Bewilligung nichts. -/
theorem neuer_arbeitgeber_bewilligung_bleibt (v : Verlauf) (heute : Datum) :
    erloschen { v with neuerArbeitgeber := true } heute = erloschen { v with neuerArbeitgeber := false } heute := rfl

/-- **Im Zweifel fragen:** Arbeitgeber und Arbeitsinspektorat können feststellen lassen, ob eine Bewilligung nötig ist. -/
theorem zweifel_feststellen_lassen :
    feststellen true .arbeitgeber = .ja ∧ feststellen true .arbeitsinspektorat = .ja ∧ feststellen true .anderer = .offen ∧ feststellen false .arbeitgeber = .nein ∧ feststellen false .anderer = .nein := by decide

/-- **Welche Behörde:** Wer die Anlage genehmigt, ist meist auch für den Schutz der Beschäftigten zuständig. Sonst ist es die Bezirksverwaltungsbehörde. -/
theorem behoerde_meist_die_der_anlage :
    zustaendig (.gewerbe true) = .genehmigungsbehoerde ∧ zustaendig .verfahrenZ2bis10 = .genehmigungsbehoerde ∧ zustaendig (.gewerbe false) = .bezirksverwaltungsbehoerde ∧ zustaendig .bergbau = .bergbaubehoerde ∧ zustaendig .anderer = .bezirksverwaltungsbehoerde := by decide

/-- **Krankenanstalt, Theater, Kino, Kraftwerk:** Genehmigt nach Landesrecht die Landesregierung, ist der Landeshauptmann zuständig, sonst die Bezirksverwaltungsbehörde. -/
theorem landeshauptmann_statt_landesregierung :
    [Fall.krankenanstalt true, .veranstaltungsstaette true, .stromerzeugung true].all (fun f => zustaendig f == .landeshauptmann) = true ∧
    [Fall.krankenanstalt false, .veranstaltungsstaette false, .stromerzeugung false].all (fun f => zustaendig f == .bezirksverwaltungsbehoerde) = true := by decide

end AustrianLawLean.ASchG.Arbeitsstaettenbewilligung
