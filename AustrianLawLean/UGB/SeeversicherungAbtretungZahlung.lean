import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Seeversicherung: Abtretung, vorläufige Zahlung, Vorschüsse (§§ 891 bis 893 UGB)

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 891 (`NOR12022428`), § 892 (`NOR12022429`), § 893 (`NOR12022430`).

Weiter zitiert (nicht Gegenstand dieses Moduls): § 363 (`NOR40069970`) Abs 2 (Transportversicherungspolizzen, die an Order lauten, können durch Indossament übertragen werden).

Laut RIS in Kraft seit 1. März 1939; eine frühere Fassung ist nicht gespeichert, das Modell nimmt kein Datum. **Geltung:** formell geltendes Recht, selten angewendet (nach der RIS-Anmerkung zu § 662 gibt es keine österreichischen Häfen; so angewendet in OGH 7Ob116/17k, 7Ob212/10t und 6Ob295/98w zu §§ 474 bis 480).

**Lesarten.** ‚Indossament‘ ist der Übertragungsvermerk auf der Urkunde; er setzt voraus, dass die Police an Order lautet (§ 363 Abs 2). Die Schadensberechnung ist die des § 882. ‚Zwei Monate seit der Anzeige‘ sind mit dem Ablauf des Tages zwei Monate später vorbei, die Pflicht beginnt am Folgetag; diese Zeitgrenze wird nicht wegen eines freien Tags verschoben (reiner Zeitablauf; die Gegenlesart, dass auch hier § 903 ABGB gilt, verschöbe den Beginn um höchstens wenige Tage). Die bedungene Zahlungsfrist dagegen ist eine Frist für eine Leistung: Ihr Ende an einem freien Tag rückt auf den nächsten Werktag (§ 903 ABGB, Art 5 EuFrÜb). Die Dritteilung nennt keine Rundung; das Ergebnis ist eine Spanne in Cent. ‚Havereifälle‘ sind Fälle, in denen Schaden und Kosten gemeinsam getragen werden.

Zitate:
* **§ 891 UGB:**
  * § 891 Satz 1: „Der Versicherte ist befugt, nicht nur die aus einem bereits eingetretenen Unfall ihm zustehenden, sondern auch die künftigen Entschädigungsansprüche einem Dritten abzutreten.“
  * § 891 Satz 2: „Ist die Police nach § 363, Abs. 2, an Order gestellt, so ist bei der Versicherung für fremde Rechnung zur Gültigkeit der ersten Übertragung das Indossament des Versicherungsnehmers genügend.“
* **§ 892 UGB:**
  * § 892 Satz 1: „Wenn nach dem Ablaufe von zwei Monaten seit der Anzeige des Unfalls die Schadensberechnung (§ 882) ohne Verschulden des Versicherten noch nicht vorgelegt, wohl aber durch ungefähre Ermittelung die Summe festgestellt worden ist, welche dem Versicherer mindestens zur Last fällt, so hat der letztere diese Summe in Anrechnung auf seine Schuld vorläufig zu zahlen, jedoch nicht vor dem Ablaufe der etwa für die Zahlung der Versicherungsgelder bedungenen Frist.“
  * § 892 Satz 2: „Soll die Zahlungsfrist mit dem Zeitpunkte beginnen, in welchem dem Versicherer die Schadensberechnung mitgeteilt ist, so wird sie in dem bezeichneten Falle von der Zeit an berechnet, in welcher dem Versicherer die vorläufige Ermittelung mitgeteilt ist.“
* **§ 893 UGB:**
  * § 893 Satz 1: „Der Versicherer hat:“
  * § 893 Z 1: „in Havereifällen zu den für die Rettung, Erhaltung oder Wiederherstellung der versicherten Sache nötigen Ausgaben in Anrechnung auf seine später festzustellende Schuld zwei Dritteile des ihm zur Last fallenden Betrags,“
  * § 893 Z 2: „bei Aufbringung des Schiffes oder der Güter den vollen Betrag der ihm zur Last fallenden Kosten des Reklameprozesses, sowie sie erforderlich werden, vorzuschießen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026 (RIS-Judikatur): je ‚UGB §N‘ und ‚HGB §N‘ (Justiz, Rechtssätze) für §§ 891 bis 893: 0 Treffer. Wortsuchen (Justiz, VwGH, VfGH; Rechtssätze und Entscheidungstexte): ‚Seeversicherung‘ 0 Rechtssätze und 2 Entscheidungstexte der Justiz (OGH 6Ob590/88 und 1Ob517/52), VwGH und VfGH 0; ‚Ristorno‘ und ‚Seeversicherungspolizze‘ 0; ‚Transportversicherung‘ 33 Rechtssätze und 120 Entscheidungstexte der Justiz, 12 des VwGH, 2 des VfGH (Land- und Binnenverkehr, nicht zur Seeversicherung durchgesehen). Zu §§ 891 bis 893 nichts.

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung belegt.

**Wortlautfragen ohne Rechtssatz** (nicht als Spannung geführt):
* § 892 Satz 1 verlangt, dass die Berechnung ohne Verschulden fehlt, sagt aber nicht, wer das beweisen muss.
* § 893 Z 1 nennt zwei Dritteile des ‚ihm zur Last fallenden Betrags‘, ohne den Zeitpunkt seiner Ermittlung.

## Befunde

* **Befund:** Den Anspruch auf Entschädigung kann der Versicherte auch abtreten, bevor der Unfall geschehen ist; bei einer an Order lautenden Police genügt für die erste Übertragung der Vermerk des Versicherungsnehmers (`abtretung_891`, `indossament_891`).
* **Befund:** Fehlt die Schadensberechnung zwei Monate nach der Anzeige ohne Verschulden des Versicherten, ist der feststehende Mindestbetrag vorläufig zu zahlen (`vorlaeufig_892`, `vorlaeufig_frist_892`).
* **Befund:** Zu den Ausgaben bei Haverei sind zwei Dritteile, zu den Kosten eines Freigabeverfahrens der volle Betrag vorzuschießen (`vorschuss_893`, `vorschuss_hoechstens_betrag`).

**Annahmen:** Mindestbetrag, Verschulden und Mitteilungstag sind Eingaben. Beträge in Cent.

## Nicht modelliert

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 891 bis 893 UGB (Seeversicherung: Abtretung, Indossament, vorläufige Zahlung, Vorschüsse) | `abtretung_891`, `indossament_891`, `vorlaeufig_892`, `vorlaeufig_frist_892`, `vorschuss_893`, `vorschuss_hoechstens_betrag`

namespace AustrianLawLean.UGB.SeeversicherungAbtretungZahlung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Ende Fristfunktion argKalender)

/-! ## Abtretung (§ 891) -/

/-- § 891 Satz 1: Kann der Versicherte den Entschädigungsanspruch an einen Dritten abtreten? Der Satz nennt eingetretene und künftige Ansprüche gleich; für andere Abtretende sagt er nichts.

@key 10001702/p891/t1/satz1 -/
def abtretbar (abtretenderIstVersicherter : Bool) (_unfallSchonEingetreten : Bool) : Wertung :=
  if abtretenderIstVersicherter then .ja else .offen

inductive Indossamentfrage where
  /-- Das Indossament des Versicherungsnehmers genügt. -/
  | indossamentDesVersicherungsnehmersGenuegt
  /-- Satz 2 sagt dazu nichts. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 891 Satz 2: Bei einer an Order gestellten Police (§ 363 Abs 2) genügt in der Versicherung für fremde Rechnung für die erste Übertragung das Indossament des Versicherungsnehmers.

@key 10001702/p891/t1/satz2 -/
def ersteUebertragung (anOrder fremdeRechnung ersteUebertragung : Bool) : Indossamentfrage :=
  if anOrder && fremdeRechnung && ersteUebertragung then .indossamentDesVersicherungsnehmersGenuegt else .nichtGeregelt

/-! ## Vorläufige Zahlung (§ 892) -/

/-- Wann eine bedungene Zahlungsfrist beginnt. -/
inductive Fristanknuepfung where
  /-- Keine Zahlungsfrist vereinbart. -/
  | keine
  /-- Feste Frist bis einschließlich dieses Tags. -/
  | bisTag (letzterTag : Datum)
  /-- Frist von so vielen Tagen ab Mitteilung der Schadensberechnung. -/
  | abMitteilungDerBerechnung (dauerTage : Nat)
  deriving DecidableEq, Repr

structure Vorlaeufig where
  anzeigeDesUnfalls : Datum
  /-- Liegt die Schadensberechnung nach § 882 schon vor? -/
  berechnungVorgelegt : Bool
  /-- Fehlt sie durch Verschulden des Versicherten? -/
  verschuldenDesVersicherten : Wertung
  /-- Durch ungefähre Ermittlung festgestellter Mindestbetrag, der dem Versicherer zur Last fällt (Cent). -/
  mindestbetragCent : Option Nat
  frist : Fristanknuepfung
  /-- Tag, an dem dem Versicherer die vorläufige Ermittlung mitgeteilt wurde. -/
  vorlaeufigMitgeteiltAm : Option Datum
  deriving DecidableEq, Repr

/-- § 892 Satz 2: Der letzte Tag der bedungenen Zahlungsfrist im Fall des § 892; knüpft sie an die Mitteilung der Schadensberechnung an, läuft sie ab der Mitteilung der vorläufigen Ermittlung. Äußeres `none`: sie läuft noch nicht (keine Mitteilung); inneres `none`: keine Frist bedungen.

@key 10001702/p892/t1/satz2 -/
def zahlungsfristEnde (f : Vorlaeufig) : Option (Option Ende) :=
  let ende (d : Datum) := Fristfunktion.zivilrecht.ende (argKalender .offen) d.toTag
  match f.frist with
  | .keine => some none
  | .bisTag t => some (some (ende t))
  | .abMitteilungDerBerechnung n => f.vorlaeufigMitgeteiltAm.map fun m => some (ende (Datum.plusTage m n))

/-- Ist der Zeitpunkt nach § 892 erreicht? Zwei Monate seit der Anzeige sind abgelaufen (nach dem Tag zwei Monate später) und die bedungene Frist ist abgelaufen. -/
def zeitErreicht (f : Vorlaeufig) (tag : Datum) : Wertung :=
  Wertung.und (Wertung.ofBool (Datum.lt (Datum.plusMonate f.anzeigeDesUnfalls 2) tag))
    (match zahlungsfristEnde f with
     | some none => .ja
     | some (some e) => (e.rechtzeitig tag.toTag).nicht
     | none => .nein)

inductive Vorlaeufigergebnis where
  /-- Vorläufig zu zahlen, in Anrechnung auf die Schuld. -/
  | zahlen (cent : Nat)
  /-- § 892 verpflichtet (noch) nicht. -/
  | nochNicht
  | offen
  deriving DecidableEq, Repr

/-- § 892 Satz 1: Fehlt die Schadensberechnung ohne Verschulden des Versicherten zwei Monate nach der Anzeige, steht aber ein Mindestbetrag fest, hat der Versicherer ihn vorläufig zu zahlen, nicht vor Ablauf der bedungenen Frist.

@key 10001702/p892/t1/satz1 -/
def vorlaeufigeZahlung (f : Vorlaeufig) (tag : Datum) : Vorlaeufigergebnis :=
  if f.berechnungVorgelegt then .nochNicht
  else match f.mindestbetragCent with
    | none => .nochNicht
    | some c =>
      match Wertung.und (zeitErreicht f tag) f.verschuldenDesVersicherten.nicht with
      | .ja => .zahlen c
      | .nein => .nochNicht
      | .offen => .offen

/-! ## Vorschüsse (§ 893) -/

/-- § 893 Z 1: In Havereifällen zwei Dritteile des zur Last fallenden Betrags zu den nötigen Ausgaben; Cent nach unten und nach oben gerundet, der Text nennt keine Rundung.

@key 10001702/p893/t1/satz1
@key 10001702/p893/z1 -/
def vorschussHavereiCent (zurLastCent : Nat) : Nat × Nat := (2 * zurLastCent / 3, (2 * zurLastCent + 2) / 3)

/-- Vorschuss auf Kosten: § 893 Z 2 nennt die Aufbringung des Schiffes oder der Güter und den Reklameprozess (Verfahren auf Freigabe). -/
inductive Vorschussfall where
  | havereiAusgaben
  /-- Kosten des Reklameprozesses bei Aufbringung von Schiff oder Gütern, sobald sie erforderlich werden. -/
  | reklameprozess (erforderlichGeworden : Bool)
  | sonstige
  deriving DecidableEq, Repr

/-- § 893: Vorzuschießen: Z 1 zwei Dritteile (Spanne der Rundung), Z 2 den vollen Betrag, sobald er erforderlich wird; andere Fälle regelt die Stelle nicht.

@key 10001702/p893/z2 -/
def vorschussCent (f : Vorschussfall) (zurLastCent : Nat) : Option (Nat × Nat) :=
  match f with
  | .havereiAusgaben => some (vorschussHavereiCent zurLastCent)
  | .reklameprozess true => some (zurLastCent, zurLastCent)
  | .reklameprozess false => some (0, 0)
  | .sonstige => none

/-! ## Sätze -/

/-- **Befund (§ 891 Satz 1):** Abtreten kann der Versicherte auch künftige Ansprüche. -/
theorem abtretung_891 :
    (∀ a, abtretbar a true = abtretbar a false) ∧ abtretbar true false = .ja ∧ abtretbar false false = .offen :=
  ⟨fun _ => rfl, rfl, rfl⟩

/-- **Befund (§ 891 Satz 2):** Nur alle drei Merkmale zusammen lassen das Indossament des Versicherungsnehmers genügen. -/
theorem indossament_891 :
    ersteUebertragung true true true = .indossamentDesVersicherungsnehmersGenuegt ∧
      ersteUebertragung false true true = .nichtGeregelt ∧ ersteUebertragung true false true = .nichtGeregelt ∧
      ersteUebertragung true true false = .nichtGeregelt := by decide

/-- Beispiel: Anzeige am 10. 3. 2027, kein Verschulden, Mindestbetrag 1000 Cent. -/
def beispiel : Vorlaeufig :=
  { anzeigeDesUnfalls := ⟨2027, 3, 10⟩, berechnungVorgelegt := false, verschuldenDesVersicherten := .nein,
    mindestbetragCent := some 1000, frist := .keine, vorlaeufigMitgeteiltAm := none }

/-- **Befund (§ 892 Satz 1):** Nach zwei Monaten ab der Anzeige ist der Mindestbetrag vorläufig zu zahlen, nicht am Tag des Ablaufs, nicht bei vorgelegter Berechnung oder Verschulden. -/
theorem vorlaeufig_892 :
    vorlaeufigeZahlung beispiel ⟨2027, 5, 10⟩ = .nochNicht ∧
      vorlaeufigeZahlung beispiel ⟨2027, 5, 11⟩ = .zahlen 1000 ∧
      vorlaeufigeZahlung { beispiel with berechnungVorgelegt := true } ⟨2027, 5, 11⟩ = .nochNicht ∧
      vorlaeufigeZahlung { beispiel with verschuldenDesVersicherten := .ja } ⟨2027, 5, 11⟩ = .nochNicht ∧
      vorlaeufigeZahlung { beispiel with verschuldenDesVersicherten := .offen } ⟨2027, 5, 11⟩ = .offen ∧
      vorlaeufigeZahlung { beispiel with mindestbetragCent := none } ⟨2027, 5, 11⟩ = .nochNicht ∧
      vorlaeufigeZahlung { beispiel with frist := .bisTag ⟨2027, 6, 30⟩ } ⟨2027, 6, 30⟩ = .nochNicht ∧
      vorlaeufigeZahlung { beispiel with frist := .bisTag ⟨2027, 6, 30⟩ } ⟨2027, 7, 1⟩ = .zahlen 1000 ∧
      vorlaeufigeZahlung { beispiel with frist := .bisTag ⟨2027, 7, 3⟩ } ⟨2027, 7, 5⟩ = .nochNicht ∧
      vorlaeufigeZahlung { beispiel with frist := .bisTag ⟨2027, 7, 3⟩ } ⟨2027, 7, 6⟩ = .zahlen 1000 := by decide +kernel

/-- **Befund (§ 892 Satz 2):** Knüpft die Frist an die Schadensberechnung an, läuft sie ab der Mitteilung der vorläufigen Ermittlung; ohne Mitteilung läuft sie nicht. -/
theorem vorlaeufig_frist_892 :
    zahlungsfristEnde { beispiel with frist := .abMitteilungDerBerechnung 30, vorlaeufigMitgeteiltAm := some ⟨2027, 6, 1⟩ } = some (some (.am (⟨2027, 7, 1⟩ : Datum).toTag)) ∧
      vorlaeufigeZahlung { beispiel with frist := .abMitteilungDerBerechnung 30, vorlaeufigMitgeteiltAm := some ⟨2027, 6, 1⟩ } ⟨2027, 7, 1⟩ = .nochNicht ∧
      vorlaeufigeZahlung { beispiel with frist := .abMitteilungDerBerechnung 30, vorlaeufigMitgeteiltAm := some ⟨2027, 6, 1⟩ } ⟨2027, 7, 2⟩ = .zahlen 1000 ∧
      vorlaeufigeZahlung { beispiel with frist := .abMitteilungDerBerechnung 30 } ⟨2028, 1, 1⟩ = .nochNicht := by decide +kernel

/-- **Befund (§ 893):** Zwei Dritteile bei Haverei, der volle Betrag beim Reklameprozess. -/
theorem vorschuss_893 :
    vorschussCent .havereiAusgaben 900 = some (600, 600) ∧ vorschussCent .havereiAusgaben 1000 = some (666, 667) ∧
      vorschussCent .havereiAusgaben 0 = some (0, 0) ∧ vorschussCent .havereiAusgaben 2 = some (1, 2) ∧
      vorschussCent (.reklameprozess true) 1000 = some (1000, 1000) ∧
      vorschussCent (.reklameprozess false) 1000 = some (0, 0) ∧ vorschussCent .sonstige 1000 = none := by decide

/-- **Befund (§ 893 Z 1):** Der Vorschuss übersteigt nie den zur Last fallenden Betrag. -/
theorem vorschuss_hoechstens_betrag (n : Nat) : (vorschussHavereiCent n).2 ≤ n := by
  unfold vorschussHavereiCent; omega

end AustrianLawLean.UGB.SeeversicherungAbtretungZahlung
