import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.UGB.SeeversicherungDoppel

/-!
# Seeversicherung: Ristorno, Rückzahlung der Prämie (§§ 894 bis 897 UGB)

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 894 (`NOR12022431`), § 895 (`NOR12022432`), § 896 (`NOR12022433`), § 897 (`NOR12022434`).

Weiter herangezogen: § 788 Abs 3 (Herabsetzung), siehe `SeeversicherungDoppel`.

Laut RIS in Kraft seit 1. März 1939; eine frühere Fassung ist nicht gespeichert, das Modell nimmt kein Datum. **Geltung:** formell geltendes Recht, selten angewendet (nach der RIS-Anmerkung zu § 662 gibt es keine österreichischen Häfen; so angewendet in OGH 7Ob116/17k, 7Ob212/10t und 6Ob295/98w zu §§ 474 bis 480).

**Lesarten.** ‚Ristorno‘ ist die Rückabwicklung der Prämie, wenn die Versicherung ganz oder teilweise gegenstandslos ist; der Versicherer behält eine Gebühr. ‚Erreicht die Prämie nicht ein Prozent‘: genau ein Prozent erreicht die Grenze. Weichen vereinbarte und ortsübliche Gebühr ab, sagt § 894 Abs 2 nicht, welche gilt (‚offen‘). Cent werden als Spanne nach unten und oben gerundet; die Rückzahlung wird nie negativ. Zum § 788 Abs 3 (dort ‚angemessene‘ Gebühr ohne Maß): Die Höhe nach § 894 Abs 2 wird nur unter der ausdrücklichen Annahme gerechnet, sie sei angemessen.

Zitate:
* **§ 894 UGB:**
  * § 894 Abs 1: „Wird die Unternehmung, auf welche sich die Versicherung bezieht, ganz oder zu einem Teile von dem Versicherten aufgegeben oder wird ohne sein Zutun die ganze versicherte Sache oder ein Teil dieser Sache der von dem Versicherer übernommenen Gefahr nicht ausgesetzt, so kann die Prämie ganz oder zu dem verhältnismäßigen Teile bis auf eine dem Versicherer gebührende Vergütung zurückgefordert oder einbehalten werden (Ristorno).“
  * § 894 Abs 2: „Die Vergütung (Ristornogebühr) besteht, sofern nicht ein anderer Betrag vereinbart oder am Orte der Versicherung üblich ist, in einem halben Prozente der ganzen oder des entsprechenden Teiles der Versicherungssumme, wenn aber die Prämie nicht ein Prozent der Versicherungssumme erreicht, in der Hälfte der ganzen oder des verhältnismäßigen Teiles der Prämie.“
* **§ 895 UGB:**
  * § 895: „Ist die Versicherung wegen Mangels des versicherten Interesses (§ 778) oder wegen Überversicherung (§ 786) unwirksam und hat sich der Versicherungsnehmer bei dem Abschlusse des Vertrags und im Falle der Versicherung für fremde Rechnung auch der Versicherte bei der Erteilung des Auftrags in gutem Glauben befunden, so kann die Prämie gleichfalls bis auf die im § 894 bezeichnete Ristornogebühr zurückgefordert oder einbehalten werden.“
* **§ 896 UGB:**
  * § 896: „Die Anwendung der Vorschriften der §§ 894, 895 wird dadurch nicht ausgeschlossen, daß der Versicherungsvertrag für den Versicherer wegen Verletzung der Anzeigepflicht oder aus anderen Gründen unverbindlich ist, selbst wenn der Versicherer ungeachtet dieser Unverbindlichkeit auf die volle Prämie Anspruch hätte.“
* **§ 897 UGB:**
  * § 897: „Ein Ristorno findet nicht statt, wenn die Gefahr für den Versicherer bereits zu laufen begonnen hat.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026 (RIS-Judikatur): je ‚UGB §N‘ und ‚HGB §N‘ (Justiz, Rechtssätze) für §§ 894 bis 897: 0 Treffer. Wortsuchen (Justiz, VwGH, VfGH; Rechtssätze und Entscheidungstexte): ‚Seeversicherung‘ 0 Rechtssätze und 2 Entscheidungstexte der Justiz (OGH 6Ob590/88 und 1Ob517/52), VwGH und VfGH 0; ‚Ristorno‘ und ‚Seeversicherungspolizze‘ 0; ‚Transportversicherung‘ 33 Rechtssätze und 120 Entscheidungstexte der Justiz, 12 des VwGH, 2 des VfGH (Land- und Binnenverkehr, nicht zur Seeversicherung durchgesehen). Zu §§ 894 bis 897 nichts.

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung belegt.

**Wortlautfragen ohne Rechtssatz** (nicht als Spannung geführt):
* § 895 verlangt guten Glauben, sagt aber nicht, wann er vorliegen muss; § 897 schließt den Ristorno auch bei den Fällen der §§ 894, 895 aus, sobald die Gefahr begonnen hat.

## Befunde

* **Befund:** Wird die Fahrt aufgegeben oder die Sache ohne eigenes Zutun nicht der Gefahr ausgesetzt, gibt es die Prämie zurück, abzüglich einer Gebühr (ohne Abrede ein halbes Prozent der Summe, bei niedriger Prämie die halbe Prämie) (`gebuehr_894`, `ristorno_894_897`).
* **Befund:** Ist der Vertrag wegen fehlenden Interesses oder Überversicherung unwirksam, gilt das nur für Gutgläubige (`guter_glaube_895`); ist der Vertrag für den Versicherer aus anderen Gründen unverbindlich, ändert das daran nichts (`unverbindlich_896`).
* **Befund:** Hat die Gefahr für den Versicherer schon begonnen, gibt es kein Ristorno (`gefahr_897`); liegt keiner der Gründe der §§ 894, 895 vor, sagt das Modell nur, dass diese Stellen nichts gewähren, nicht dass die Prämie jedenfalls bleibt.

**Annahmen:** Der betroffene Anteil wird als Bruch `zaehler/nenner` angegeben. Beträge in Cent.

## Nicht modelliert

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 894 bis 897 UGB (Seeversicherung: Ristorno, Ristornogebühr, Gefahrbeginn) | `gebuehr_894`, `ristorno_894_897`, `guter_glaube_895`, `unverbindlich_896`, `gefahr_897`, `herabsetzung_gebuehr`

namespace AustrianLawLean.UGB.SeeversicherungRistorno

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Ristorno (§§ 894 bis 897) -/

/-- Der Grund der Rückzahlung. -/
inductive Grund where
  /-- § 894 Abs 1: Die Unternehmung wird ganz oder teilweise vom Versicherten aufgegeben. -/
  | unternehmungAufgegeben (vomVersicherten : Wertung)
  /-- § 894 Abs 1: Die Sache oder ein Teil wird ohne sein Zutun der übernommenen Gefahr nicht ausgesetzt. -/
  | gefahrNichtAusgesetzt (ohneZutun : Wertung)
  /-- § 895: unwirksam wegen Mangels des Interesses (§ 778) oder Überversicherung (§ 786). `vn`/`versicherter`: guter Glaube. -/
  | unwirksam (interesseOderUeberversicherung vnGutglaeubig : Wertung) (fremdeRechnung : Bool) (versicherterGutglaeubigBeiAuftrag : Wertung)
  | anderer
  deriving DecidableEq, Repr

/-- § 894 Abs 1 und § 895: Liegt ein Rückzahlungsgrund vor? Bei fremder Rechnung muss auch der Versicherte beim Auftrag gutgläubig gewesen sein.

@key 10001702/p895/t1 -/
def grundVorhanden : Grund → Wertung
  | .unternehmungAufgegeben v => v
  | .gefahrNichtAusgesetzt o => o
  | .unwirksam u vn f a => Wertung.und u (Wertung.und vn (if f then a else .ja))
  | .anderer => .offen

/-- Die Werte des Vertrags. `anteil` = `zaehler/nenner`: der betroffene Teil (ganz oder verhältnismäßig). -/
structure Vertrag where
  summeCent : Nat
  praemieCent : Nat
  zaehler : Nat
  nenner : Nat
  /-- Vereinbarte Ristornogebühr (Cent). -/
  vereinbartCent : Option Nat
  /-- Am Versicherungsort übliche Gebühr (Cent). -/
  ueblichCent : Option Nat
  deriving DecidableEq, Repr

/-- § 894 Abs 2: Die gesetzliche Gebühr des betroffenen Teils, als Bruch `Zähler/Nenner` in Cent: ein halbes Prozent der (verhältnismäßigen) Versicherungssumme; erreicht die Prämie nicht ein Prozent der Summe, die Hälfte der (verhältnismäßigen) Prämie. -/
def gesetzlicheGebuehr (v : Vertrag) : Nat × Nat :=
  if v.praemieCent * 100 < v.summeCent then (v.praemieCent * v.zaehler, 2 * v.nenner)
  else (v.summeCent * v.zaehler, 200 * v.nenner)

/-- § 894 Abs 2: Ristornogebühr. Vereinbart oder ortsüblich geht vor; weichen beide ab, sagt der Text nicht, welche gilt (`none`). Sonst die gesetzliche, als Spanne der Rundung in Cent.

@key 10001702/p894/abs2 -/
def gebuehr (v : Vertrag) : Option (Nat × Nat) :=
  match v.vereinbartCent, v.ueblichCent with
  | some a, some b => if a = b then some (a, a) else none
  | some a, none => some (a, a)
  | none, some b => some (b, b)
  | none, none =>
    let (z, n) := gesetzlicheGebuehr v
    some (z / n, (z + n - 1) / n)

/-- Die betroffene Prämie (ganz oder verhältnismäßig), als Spanne der Rundung. -/
def betroffenePraemie (v : Vertrag) : Nat × Nat :=
  (v.praemieCent * v.zaehler / v.nenner, (v.praemieCent * v.zaehler + v.nenner - 1) / v.nenner)

inductive Ergebnis where
  /-- Zurückzufordern oder einzubehalten: Spanne in Cent (Rundung). -/
  | zurueck (mindestensCent hoechstensCent : Nat)
  | keinRistorno
  /-- Nach §§ 894, 895 gibt es nichts zurück; über andere Anspruchsgründe sagen die Stellen nichts. -/
  | nichtNachDieserStelle
  | offen
  deriving DecidableEq, Repr

/-- § 894 Abs 1, § 895, § 896, § 897: Rückzahlung der Prämie des betroffenen Teils abzüglich der Ristornogebühr (nie unter null). Kein Ristorno, wenn die Gefahr für den Versicherer schon begonnen hat (§ 897, `gefahrHatBegonnen`); liegt kein Grund nach §§ 894, 895 vor, `nichtNachDieserStelle`. `unverbindlich` (Verletzung der Anzeigepflicht oder andere Gründe) ändert nichts (§ 896). Ein Anteil über 1 oder ein Nenner 0 ist keine zulässige Angabe (`offen`).

@key 10001702/p894/abs1
@key 10001702/p896/t1
@key 10001702/p897/t1 -/
def ristorno (g : Grund) (v : Vertrag) (_unverbindlich : Bool) (gefahrHatBegonnen : Wertung) : Ergebnis :=
  if v.nenner = 0 ∨ v.nenner < v.zaehler then .offen
  else match gefahrHatBegonnen, grundVorhanden g with
    | .ja, _ => .keinRistorno
    | _, .nein => .nichtNachDieserStelle
    | .offen, _ => .offen
    | _, .offen => .offen
    | .nein, .ja =>
      match gebuehr v with
      | none => .offen
      | some (gmin, gmax) =>
        let (pmin, pmax) := betroffenePraemie v
        .zurueck (pmin - gmax) (pmax - gmin)

/-! ## Anschluss an die Herabsetzung (§ 788 Abs 3) -/

open AustrianLawLean.UGB.SeeversicherungDoppel (ristornogebuehrSteht) in
/-- § 788 Abs 3 gewährt eine ‚angemessene‘ Gebühr ohne Maß. Wird angenommen, dass dafür § 894 Abs 2 angemessen ist (eigene Lesart, `angemessenWie894`), rechnet die Funktion die Gebühr auf den herabgesetzten Teil; sonst `none`. -/
def gebuehrBeiHerabsetzung (v : Vertrag) (ohneKenntnis unverzueglich : Wertung) (verlangt : Bool) (angemessenWie894 : Wertung) : Option (Nat × Nat) :=
  if ristornogebuehrSteht ohneKenntnis unverzueglich verlangt = .ja ∧ angemessenWie894 = .ja then gebuehr v else none

/-! ## Sätze -/

/-- Beispiel: Summe 1 000 000 Cent, Prämie 20 000 Cent (2 %), ganzer Betrag, nichts vereinbart. -/
def beispiel : Vertrag :=
  { summeCent := 1000000, praemieCent := 20000, zaehler := 1, nenner := 1, vereinbartCent := none, ueblichCent := none }

/-- **Befund (§ 894 Abs 2):** Die gesetzliche Gebühr ist ein halbes Prozent der Summe, bei Prämie unter einem Prozent die halbe Prämie; genau ein Prozent erreicht die Grenze. -/
theorem gebuehr_894 :
    gebuehr beispiel = some (5000, 5000) ∧
      gebuehr { beispiel with praemieCent := 10000 } = some (5000, 5000) ∧
      gebuehr { beispiel with praemieCent := 9999 } = some (4999, 5000) ∧
      gebuehr { beispiel with zaehler := 1, nenner := 4 } = some (1250, 1250) ∧
      gebuehr { beispiel with praemieCent := 10050 } = some (5000, 5000) ∧
      gebuehr { beispiel with zaehler := 3, nenner := 4 } = some (3750, 3750) ∧
      gebuehr { beispiel with praemieCent := 9000, zaehler := 3, nenner := 4 } = some (3375, 3375) ∧
      gebuehr { beispiel with praemieCent := 9000, zaehler := 1, nenner := 2 } = some (2250, 2250) ∧
      gebuehr { beispiel with vereinbartCent := some 300 } = some (300, 300) ∧
      gebuehr { beispiel with ueblichCent := some 400 } = some (400, 400) ∧
      gebuehr { beispiel with vereinbartCent := some 300, ueblichCent := some 300 } = some (300, 300) ∧
      gebuehr { beispiel with vereinbartCent := some 300, ueblichCent := some 400 } = none := by decide

/-- **Befund (§§ 894, 897):** Zurück gibt es die Prämie bis auf die Gebühr, nicht aber, wenn die Gefahr schon begonnen hat; ein zu hoher Betrag der Gebühr führt nie unter null. -/
theorem ristorno_894_897 :
    ristorno (.unternehmungAufgegeben .ja) beispiel false .nein = .zurueck 15000 15000 ∧
      ristorno (.unternehmungAufgegeben .ja) { beispiel with zaehler := 3, nenner := 4 } false .nein = .zurueck 11250 11250 ∧
      ristorno (.gefahrNichtAusgesetzt .ja) { beispiel with zaehler := 1, nenner := 4 } false .nein = .zurueck 3750 3750 ∧
      ristorno (.unternehmungAufgegeben .ja) beispiel false .ja = .keinRistorno ∧
      ristorno (.unternehmungAufgegeben .ja) beispiel false .offen = .offen ∧
      ristorno (.unternehmungAufgegeben .nein) beispiel false .nein = .nichtNachDieserStelle ∧
      ristorno (.unternehmungAufgegeben .offen) beispiel false .nein = .offen ∧
      ristorno .anderer beispiel false .nein = .offen ∧
      ristorno (.unternehmungAufgegeben .ja) { beispiel with vereinbartCent := some 99999 } false .nein = .zurueck 0 0 ∧
      ristorno (.unternehmungAufgegeben .ja) { beispiel with zaehler := 2 } false .nein = .offen := by decide

/-- **Befund (§ 895):** Der gute Glaube beider Personen zählt bei fremder Rechnung, bei eigener nur der des Versicherungsnehmers. -/
theorem guter_glaube_895 :
    ristorno (.unwirksam .ja .ja false .nein) beispiel false .nein = .zurueck 15000 15000 ∧
      ristorno (.unwirksam .ja .ja true .ja) beispiel false .nein = .zurueck 15000 15000 ∧
      ristorno (.unwirksam .ja .ja true .nein) beispiel false .nein = .nichtNachDieserStelle ∧
      ristorno (.unwirksam .ja .nein false .ja) beispiel false .nein = .nichtNachDieserStelle ∧
      ristorno (.unwirksam .nein .ja false .ja) beispiel false .nein = .nichtNachDieserStelle ∧
      ristorno (.unwirksam .ja .ja false .nein) beispiel false .ja = .keinRistorno := by decide

/-- **Befund (§ 896):** Die Unverbindlichkeit des Vertrags ändert am Ristorno nichts. -/
theorem unverbindlich_896 (g : Grund) (v : Vertrag) (w : Wertung) : ristorno g v true w = ristorno g v false w := rfl

/-- **Befund (§ 897):** Sobald die Gefahr begonnen hat, gibt es bei keinem Grund ein Ristorno (soweit die Angaben zum Anteil zulässig sind). -/
theorem gefahr_897 (g : Grund) (v : Vertrag) (u : Bool) (h : ¬(v.nenner = 0 ∨ v.nenner < v.zaehler)) :
    ristorno g v u .ja = .keinRistorno := by
  unfold ristorno
  rw [ite_eq_right h]

/-- **Befund (§ 788 Abs 3):** Die Gebühr wird nur unter der ausdrücklichen Annahme nach § 894 gerechnet. -/
theorem herabsetzung_gebuehr :
    gebuehrBeiHerabsetzung beispiel .ja .ja true .ja = some (5000, 5000) ∧
      gebuehrBeiHerabsetzung beispiel .ja .ja true .offen = none ∧
      gebuehrBeiHerabsetzung beispiel .ja .ja false .ja = none ∧
      gebuehrBeiHerabsetzung beispiel .ja .nein true .ja = none := by decide

end AustrianLawLean.UGB.SeeversicherungRistorno
