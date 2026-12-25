import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.ABGB.ErsatzUmfang

/-!
# Naturalersatz, Schätzungswert, Schadloshaltung und volle Genugtuung (§ 1323 ABGB)

Fassung: RIS, geltende Fassung vom 25. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 1323 (`NOR12019067`).

Zitate:
* **§ 1323 ABGB:** „Um den Ersatz eines verursachten Schadens zu leisten, muß Alles in den vorigen Stand zurückversetzt, oder, wenn dieses nicht thunlich ist, der Schätzungswerth vergütet werden. Betrifft der Ersatz nur den erlittenen Schaden, so wird er eigentlich eine Schadloshaltung; wofern er sich aber auch auf den entgangenen Gewinn und die Tilgung der verursachten Beleidigung erstreckt, volle Genugthuung genannt.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Verhältnis zu den §§ 1324, 1331, 1332, 1332a

§ 1323 nennt die Arten des Ersatzes. Welche gebührt, sagt § 1324 nach dem Verschuldensgrad (`ErsatzUmfang.art1324`, `ABGB.ErsatzUmfang`); die Berechnung des Vermögensschadens nach den §§ 1331, 1332 steht dort. Für verletzte Tiere gibt § 1332a die tatsächlich aufgewendeten Heilungskosten auch über dem Wert des Tieres, soweit ein verständiger Tierhalter sie aufgewendet hätte (dort modelliert).

## Rechtsprechung

Abfrage am 25. 12. 2026, Justiz: `ris.py judikatur "ABGB § 1323"`, 485 Treffer, die ersten 20 gelistet. Nicht abgefragt: die übrigen Treffer, VwGH und VfGH.
* **OGH RS0030228:** »Der Schadenersatzanspruch geht primär auf Naturalersatz. Dem Wiederherstellungsbefehl ist Genüge getan, wenn eine im wesentlichen gleiche Lage (Ersatzlage) hergestellt wird.«
* **§ 1323, OGH RS0030487:** »Der Naturalersatz durch Reparatur des beschädigten Kraftfahrzeuges muss nicht schon deshalb untunlich sein, weil die Reparaturkosten etwa höher liegen als der Schätzungswert der gemeine Wert, den das Fahrzeug zur Zeit der Beschädigung hatte.« Die Tunlichkeit bleibt deshalb Wertung; die Kosten allein entscheiden sie nicht.
* **OGH RS0060539** (Naturalherstellung als gleichartiger, wirtschaftlich gleichwertiger Zustand), **RS0030206** (wirtschaftliche Betrachtungsweise, Zeitwert bei Zubehör), **RS0022849** (neu für alt), **RS0022834** (Differenzrechnung). Die letzten vier sind nicht modelliert.

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung, die sich aus den gelesenen Rechtssätzen belegen ließe.

## Befunde

* **§ 1323 Satz 1: Zuerst ist der vorige Stand herzustellen; nur wenn das nicht tunlich ist, wird der Schätzungswert vergütet (`tunlich_naturalersatz`, `untunlich_geld`).**
* **§ 1323 Satz 2 mit § 1324: Schadloshaltung umfasst den erlittenen Schaden, volle Genugtuung auch den entgangenen Gewinn und die Tilgung der Beleidigung (`schadloshaltung_ohne_gewinn`, `volle_genugtuung_alles`, `vorsatz_beispiel`).**

**Annahmen:** (1) Ob die Zurückversetzung tunlich ist, ist eine Wertung. (2) Die Beträge für erlittenen Schaden, entgangenen Gewinn und Beleidigung sind Eingaben in Cent; die Höhe wird nicht ermittelt. (3) Ohne Verschulden ist nach dem Modell keine Art bestimmt (`none`).

## Nicht modelliert

* Wann die Herstellung untunlich ist (insbesondere Kosten), der Vorteilsausgleich (neu für alt), die Höhe des Schätzungswerts, das Wahlrecht des Geschädigten.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 1323 ABGB (Naturalersatz, Schätzungswert, Arten des Ersatzes), OGH RS0030228 | `untunlich_geld`, `volle_genugtuung_alles`, `vorsatz_beispiel`

namespace AustrianLawLean.ABGB.Naturalersatz

open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.ABGB.Schadenersatz (Verschuldensgrad)
open AustrianLawLean.ABGB.ErsatzUmfang (Ersatzart art1324)

/-- § 1323 Satz 2: Der in Geld zu ersetzende Betrag aus erlittenem Schaden, entgangenem Gewinn und Tilgung der Beleidigung: die
    Schadloshaltung umfasst nur den erlittenen Schaden, die volle Genugtuung alle drei.
    * @key 10001622/p1323/t1/satz2 -/
def betragCent (a : Ersatzart) (erlittenCent gewinnCent beleidigungCent : Nat) : Nat :=
  match a with
  | .schadloshaltung => erlittenCent
  | .volleGenugtuung => erlittenCent + gewinnCent + beleidigungCent

/-- Was ist zu leisten? -/
inductive Ersatz where
  /-- Zurückversetzung in den vorigen Stand. -/
  | vorigerStand
  /-- Vergütung in Geld: Schätzungswert samt dem, was die Ersatzart umfasst. -/
  | geld (betragCent : Nat)
  /-- Hängt an der offenen Tunlichkeit. -/
  | offen
  deriving DecidableEq, Repr

/-- § 1323: Zuerst die Zurückversetzung in den vorigen Stand; ist sie nicht tunlich, wird in Geld vergütet, mit dem Betrag
    nach der Ersatzart (`betragCent`).
    * @key 10001622/p1323/t1/satz1 -/
def ersatz (tunlich : Wertung) (a : Ersatzart) (erlittenCent gewinnCent beleidigungCent : Nat) : Ersatz :=
  match tunlich with
  | .ja => .vorigerStand
  | .nein => .geld (betragCent a erlittenCent gewinnCent beleidigungCent)
  | .offen => .offen

/-- **Befund:** Ist die Zurückversetzung tunlich, ist sie geschuldet, gleich welcher Betrag sonst gälte. -/
theorem tunlich_naturalersatz (a : Ersatzart) (e g b : Nat) : ersatz .ja a e g b = .vorigerStand := rfl

/-- **Befund:** Ist sie nicht tunlich, ist in Geld zu vergüten; offene Tunlichkeit lässt es offen. -/
theorem untunlich_geld :
    ersatz .nein .schadloshaltung 100 20 3 = .geld 100 ∧ ersatz .nein .volleGenugtuung 100 20 3 = .geld 123 ∧
    ersatz .offen .volleGenugtuung 100 20 3 = .offen := by decide

/-- Betrag nach dem Verschuldensgrad: die Art aus § 1324 (`ErsatzUmfang.art1324`); ohne Verschulden keine Aussage. -/
def betragNachVerschulden (g : Verschuldensgrad) (erlittenCent gewinnCent beleidigungCent : Nat) : Option Nat :=
  (art1324 g).map (fun a => betragCent a erlittenCent gewinnCent beleidigungCent)

/-- **Befund:** Die Schadloshaltung umfasst weder Gewinn noch Beleidigung. -/
theorem schadloshaltung_ohne_gewinn (e g b : Nat) : betragCent .schadloshaltung e g b = e := by rfl

/-- **Befund:** Die volle Genugtuung ist nie kleiner als die Schadloshaltung. -/
theorem volle_genugtuung_alles (e g b : Nat) :
    betragCent .volleGenugtuung e g b = e + g + b ∧ betragCent .schadloshaltung e g b ≤ betragCent .volleGenugtuung e g b := by
  refine ⟨rfl, ?_⟩
  show e ≤ e + g + b
  omega

/-- **Befund (Beispiel):** 1 000 Euro Schaden, 300 Euro entgangener Gewinn: bei leichter Fahrlässigkeit 1 000 Euro, bei Vorsatz
    1 300 Euro, ohne Verschulden keine Aussage. -/
theorem vorsatz_beispiel :
    betragNachVerschulden .leicht 100000 30000 0 = some 100000 ∧
    betragNachVerschulden .vorsatz 100000 30000 0 = some 130000 ∧
    betragNachVerschulden .keines 100000 30000 0 = none := by decide

end AustrianLawLean.ABGB.Naturalersatz
