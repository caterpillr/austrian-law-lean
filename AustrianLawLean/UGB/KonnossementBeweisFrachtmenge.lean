import AustrianLawLean.Grundlagen.Wertung

/-!
# Seehandel: Konnossement als Beweisgrundlage und Frachtmenge (§§ 655 bis 657 UGB)

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 655 (`NOR12022190`), § 656 (`NOR12022191`), § 657 (`NOR12022192`).

Fünftes Buch ‚Seehandel‘, Vierter Abschnitt ‚Frachtgeschäft zur Beförderung von Gütern‘. §§ 655 bis 657 stehen laut RIS seit 1. 1. 1940 in Kraft; eine frühere Fassung ist nicht gespeichert, und das Modell nimmt kein Datum (es antwortet für diese Fassung). **Geltung:** Es gilt, was zu den Allgemeinen Vorschriften des Seehandels (Paket 10) belegt ist: formell geltendes Recht ohne praktischen Anwendungsfall (nach der RIS-Anmerkung zu § 662 gibt es keine österreichischen Häfen), kein authentischer Text. **Vorrang:** Österreich ist Vertragsstaat der Hamburger Regeln (Übereinkommen der Vereinten Nationen über die Güterbeförderung auf See; so OGH 7Ob212/10t); wo sie nach ihrem Art. 2 gelten, gehen sie vor. Ihr Inhalt ist nicht modelliert und nicht nachgelesen; gerechnet ist nur der UGB-Text. Modelliert ist, welche Urkunde im Verhältnis zum Empfänger oder Befrachter maßgebend ist (§ 656 Abs 1 und 3), wann das Konnossement die Vermutung der beschriebenen Übernahme begründet (§ 656 Abs 2) und wann seine Mengenangabe für die Fracht entscheidet (§ 657). § 655 verweist nur auf § 654 (Paket 14). Wo der Text schweigt, ist das Ergebnis `offen` oder ‚nicht geregelt‘, nie ‚nein‘.

Zitate:
* **§ 655 UGB:**
  * § 655: „§ 654 gilt auch, wenn der Frachtvertrag vor der Erreichung des Bestimmungshafens infolge eines Zufalls nach den §§ 628 bis 641 aufgelöst wird.“
* **§ 656 UGB:**
  * § 656 Abs 1: „Das Konnossement ist für das Rechtsverhältnis zwischen dem Verfrachter und dem Empfänger der Güter maßgebend.“
  * § 656 Abs 2 Satz 1: „Das Konnossement begründet insbesondere die Vermutung, daß der Verfrachter die Güter so übernommen hat, wie sie nach § 643 Nr. 8, § 660 beschrieben sind.“
  * § 656 Abs 2 Satz 2: „Dies gilt nicht:“
  * § 656 Abs 2 Z 1: „wenn das Konnossement einen Zusatz nach § 646 enthält;“
  * § 656 Abs 2 Z 2: „hinsichtlich des Inhalts solcher Güter, die nach dem Konnossement dem Schiffer in Verpackung oder in geschlossenen Gefäßen übergeben worden sind, wenn das Konnossement mit dem Zusatz: „Inhalt unbekannt“ oder mit einem gleichbedeutenden Zusatz versehen ist.“
  * § 656 Abs 3: „Für das Rechtsverhältnis zwischen dem Verfrachter und dem Befrachter bleiben die Bestimmungen des Frachtvertrages maßgebend.“
* **§ 657 UGB:**
  * § 657 Abs 1 Satz 1: „Ist die Fracht nach der Menge (Maß, Zahl oder Gewicht) der Güter bedungen und im Konnossement die Menge angegeben, so ist diese Angabe für die Berechnung der Fracht entscheidend, wenn nicht das Konnossement eine abweichende Bestimmung enthält.“
  * § 657 Abs 1 Satz 2: „Als eine solche ist ein Zusatz nach § 646 nicht anzusehen.“
  * § 657 Abs 2: „Wird wegen der Fracht auf den Frachtvertrag verwiesen, so sind hierin die Bestimmungen über Löschzeit, Überliegezeit und Liegegeld nicht als einbegriffen anzusehen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026: je Paragraph ‚UGB §N‘ und ‚HGB §N‘ (Justiz, Rechtssätze, bis 100 Treffer) für §§ 655, 656 und 657 (je 0 Treffer). Daneben die Wörter Haverei, Konnossement, Überfahrt, Überfahrtsgeld, Schiffsreise, Kreuzfahrt und Verfrachter in Rechtssätzen und Entscheidungstexten (Justiz und VwGH). Der VfGH wurde nicht abgefragt. Zu diesen Paragraphen keine Rechtssätze; in den gelesenen Entscheidungstexten keine Stelle dazu gefunden (nicht alle Treffer der Wortsuchen wurden gelesen). Die Rechtssätze zum Konnossement betreffen Gerichtsstand, Akkreditiv, Orderpapier und ausländische Entscheidungen und sind hier nicht einschlägig.

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung belegt.

**Wortlautfragen ohne Rechtssatz** (nicht als Spannung geführt):
* § 656 Abs 2 Satz 1 spricht von einer Vermutung und sagt ‚insbesondere‘. Ob sie widerlegt werden kann, sagt der Text nicht: Ist das Gegenteil bewiesen, gibt das Modell `offen`, nicht ‚nein‘. Außerhalb der genannten Angaben (Art, Maß, Zahl oder Gewicht, Merkzeichen, äußerlich erkennbare Verfassung nach § 643 Nr. 8; Art und Wert nach § 660) ist wegen ‚insbesondere‘ nichts gesagt (`offen`).
* § 656 Abs 2 Z 2 nimmt nur den Inhalt verpackter Güter aus; die Angaben zur Verpackung selbst bleiben. Das Modell prüft die Ausnahme daher nur bei der Angabe über den Inhalt.
* Wie § 656 Abs 1 und 3 zueinander stehen, wenn der Befrachter zugleich Empfänger ist, sagt der Text nicht; das Modell nimmt die Rolle als Eingabe.

## Befunde

* Der Befrachter bleibt am Frachtvertrag (§ 656 Abs 3), der Empfänger am Konnossement (§ 656 Abs 1) gemessen (`urkunde_656`).
* Ein Zusatz nach § 646 nimmt die Vermutung weg (§ 656 Abs 2 Z 1), hindert aber nicht, dass die Mengenangabe des Konnossements für die Fracht entscheidet (§ 657 Abs 1 Satz 2; `zusatz_646_beide_seiten`).

## Nicht modelliert

* @nicht-modelliert p655/t1: Reiner Verweis: § 654 gilt auch bei Auflösung vor Erreichen des Bestimmungshafens nach §§ 628 bis 641; die Regel des § 654 steht in einem anderen Paket, die Auflösung in §§ 628 ff (Paket 14); hier wäre nur die Wiederholung beider Voraussetzungen als Eingabe möglich.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 655 bis 657 UGB (Seehandel: Konnossement als Beweisgrundlage, Vermutung der Übernahme, Frachtmenge) | `urkunde_656`, `vermutung_656_gdw`, `menge_657_gdw`, `zusatz_646_beide_seiten`

namespace AustrianLawLean.UGB.KonnossementBeweisFrachtmenge

open AustrianLawLean.Grundlagen.Wertung

/-! ## § 656: maßgebende Urkunde und Vermutung -/

/-- Wessen Verhältnis zum Verfrachter beurteilt wird; ‚andere‘ ist jede weitere Person. -/
inductive Partei656 where
  /-- Der Empfänger der Güter. -/
  | empfaenger
  /-- Der Befrachter. -/
  | befrachter
  /-- Eine andere Person. -/
  | andere
  deriving DecidableEq, Repr

/-- Die Urkunde, die das Rechtsverhältnis bestimmt. -/
inductive Grundlage656 where
  /-- Das Konnossement. -/
  | konnossement
  /-- Der Frachtvertrag. -/
  | frachtvertrag
  /-- § 656 sagt nichts. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 656 Abs 1 und 3: Das Verhältnis zum Empfänger bestimmt das Konnossement, das zum Befrachter der Frachtvertrag; für andere sagt § 656 nichts.

@key p656/abs1
@key p656/abs3 -/
def massgebendeGrundlage (p : Partei656) : Grundlage656 :=
  match p with
  | .empfaenger => .konnossement
  | .befrachter => .frachtvertrag
  | .andere => .nichtGeregelt

/-- **Befund (§ 656 Abs 1 und 3):** Empfänger: Konnossement; Befrachter: Frachtvertrag; sonst nicht geregelt. -/
theorem urkunde_656 :
    massgebendeGrundlage .empfaenger = .konnossement ∧ massgebendeGrundlage .befrachter = .frachtvertrag ∧
      massgebendeGrundlage .andere = .nichtGeregelt := by decide

/-- Die Angabe über die Güter, um die es geht: die in § 643 Nr. 8 und § 660 genannten, der Inhalt verpackter Güter oder eine andere. -/
inductive Angabe656 where
  /-- Die Art der Güter. -/
  | art
  /-- Maß, Zahl oder Gewicht. -/
  | masszahlGewicht
  /-- Die Merkzeichen. -/
  | merkzeichen
  /-- Die äußerlich erkennbare Verfassung und Beschaffenheit. -/
  | aeusserlicheBeschaffenheit
  /-- Der Wert des Gutes (§ 660). -/
  | wert
  /-- Der Inhalt von Gütern in Verpackung oder geschlossenen Gefäßen. -/
  | inhaltVerpackterGueter
  /-- Eine andere Angabe. -/
  | andere
  deriving DecidableEq, Repr

/-- Die Zusätze, die nach § 656 Abs 2 die Vermutung ausschließen. -/
structure Zusaetze656 where
  /-- Zusatz nach § 646 (Z 1). -/
  nachParagraph646 : Wertung
  /-- Nach dem Konnossement dem Schiffer in Verpackung oder geschlossenen Gefäßen übergeben (Z 2). -/
  nachKonnossementVerpackt : Wertung
  /-- Zusatz ‚Inhalt unbekannt‘ oder gleichbedeutend (Z 2). -/
  inhaltUnbekannt : Wertung
  deriving DecidableEq, Repr

/-- § 656 Abs 2: Besteht die Vermutung, dass der Verfrachter die Güter so übernommen hat, wie sie beschrieben sind? Nur im Verhältnis zum Empfänger (Abs 3 lässt den Befrachter beim Frachtvertrag); der Zusatz nach § 646 nimmt sie ganz weg (Z 1), Verpackung mit ‚Inhalt unbekannt‘ für den Inhalt (Z 2); für andere Angaben sagt der Text wegen ‚insbesondere‘ nichts.

@key p656/abs2/satz1
@key p656/abs2/satz2
@key p656/abs2/z1
@key p656/abs2/z2 -/
def vermutungUebernahme (p : Partei656) (a : Angabe656) (z : Zusaetze656) : Wertung :=
  match p with
  | .empfaenger =>
    match a with
    | .andere => .offen
    | .inhaltVerpackterGueter =>
      Wertung.und (Wertung.nicht z.nachParagraph646)
        (Wertung.nicht (Wertung.und z.nachKonnossementVerpackt z.inhaltUnbekannt))
    | _ => Wertung.nicht z.nachParagraph646
  | _ => .offen

/-- **Befund (§ 656 Abs 2):** Für die genannten Angaben besteht die Vermutung genau ohne Zusatz nach § 646; beim Inhalt verpackter Güter muss außerdem die Kombination aus Verpackung und ‚Inhalt unbekannt‘ fehlen; die Angabe ‚andere‘ bleibt offen; im Verhältnis zum Befrachter ebenfalls. -/
theorem vermutung_656_gdw (a b c : Wertung) :
    vermutungUebernahme .empfaenger .art ⟨a, b, c⟩ = Wertung.nicht a ∧
      vermutungUebernahme .empfaenger .wert ⟨a, b, c⟩ = Wertung.nicht a ∧
      vermutungUebernahme .empfaenger .inhaltVerpackterGueter ⟨a, b, c⟩ = Wertung.und (Wertung.nicht a) (Wertung.nicht (Wertung.und b c)) ∧
      vermutungUebernahme .empfaenger .andere ⟨a, b, c⟩ = .offen ∧ vermutungUebernahme .befrachter .art ⟨a, b, c⟩ = .offen := by
  cases a <;> cases b <;> cases c <;> decide

/-- Beispiele: ohne Zusatz besteht die Vermutung für Art und Inhalt; ‚Inhalt unbekannt‘ allein ohne Verpackung schadet nicht; beides zusammen nimmt sie nur beim Inhalt weg. -/
theorem vermutung_656_beispiele :
    vermutungUebernahme .empfaenger .art ⟨.nein, .nein, .nein⟩ = .ja ∧
      vermutungUebernahme .empfaenger .inhaltVerpackterGueter ⟨.nein, .nein, .ja⟩ = .ja ∧
      vermutungUebernahme .empfaenger .inhaltVerpackterGueter ⟨.nein, .ja, .ja⟩ = .nein ∧
      vermutungUebernahme .empfaenger .art ⟨.nein, .ja, .ja⟩ = .ja ∧
      vermutungUebernahme .empfaenger .art ⟨.ja, .nein, .nein⟩ = .nein := by decide

/-- § 656 Abs 2 Satz 1: Ist die Übernahme wie beschrieben anzunehmen? Bei Vermutung ohne bewiesenes Gegenteil `ja`; ist das Gegenteil bewiesen oder besteht keine Vermutung, `offen`, denn die Widerlegbarkeit regelt der Text nicht. -/
def uebernahmeWieBeschrieben (vermutung gegenteilBewiesen : Wertung) : Wertung :=
  match vermutung, gegenteilBewiesen with
  | .ja, .nein => .ja
  | _, _ => .offen

/-- **Befund (§ 656 Abs 2):** Die Annahme ist `ja` genau bei Vermutung und feststehend fehlendem Gegenbeweis, nie `nein`. -/
theorem uebernahme_656_gdw (v g : Wertung) :
    (uebernahmeWieBeschrieben v g = .ja ↔ v = .ja ∧ g = .nein) ∧ uebernahmeWieBeschrieben v g ≠ .nein := by
  cases v <;> cases g <;> decide

/-! ## § 657: Frachtmenge -/

/-- Was das Konnossement außer der Mengenangabe über die Berechnung bestimmt. -/
inductive Abweichung657 where
  /-- Keine abweichende Bestimmung. -/
  | keine
  /-- Nur ein Zusatz nach § 646. -/
  | zusatz646
  /-- Eine andere abweichende Bestimmung. -/
  | andere
  deriving DecidableEq, Repr

/-- § 657 Abs 1: Die Mengenangabe im Konnossement ist für die Fracht entscheidend, wenn die Fracht nach der Menge bedungen und die Menge angegeben ist und das Konnossement keine abweichende Bestimmung enthält; ein Zusatz nach § 646 ist keine. Fehlt die Fracht nach Menge oder die Angabe, sagt der Satz nichts (`offen`).

@key p657/abs1/satz1
@key p657/abs1/satz2 -/
def mengeEntscheidend (frachtNachMenge mengeAngegeben : Wertung) (a : Abweichung657) : Wertung :=
  match Wertung.und frachtNachMenge mengeAngegeben with
  | .ja => match a with
    | .andere => .nein
    | _ => .ja
  | _ => .offen

/-- **Befund (§ 657 Abs 1):** Entscheidend ist die Angabe genau bei Mengenfracht und Angabe ohne andere abweichende Bestimmung; der Zusatz nach § 646 wirkt wie keine; mit anderer Bestimmung ist sie es nicht. -/
theorem menge_657_gdw (m a : Wertung) :
    (mengeEntscheidend m a .keine = .ja ↔ m = .ja ∧ a = .ja) ∧ mengeEntscheidend m a .zusatz646 = mengeEntscheidend m a .keine ∧
      (mengeEntscheidend m a .andere = .nein ↔ m = .ja ∧ a = .ja) ∧ mengeEntscheidend m a .keine ≠ .nein := by
  cases m <;> cases a <;> decide

/-- § 657 Abs 1 Satz 1: Die Fracht in Cent aus dem bedungenen Satz je Mengeneinheit und der Menge des Konnossements; nur, wenn die Angabe entscheidend ist, sonst keine Zahl. -/
def frachtNachKonnossementCent (entscheidend : Wertung) (satzJeEinheitCent mengeImKonnossement : Nat) : Option Nat :=
  match entscheidend with
  | .ja => some (satzJeEinheitCent * mengeImKonnossement)
  | _ => none

/-- **Befund (§ 657 Abs 1):** Ist die Angabe entscheidend, ist die Fracht Satz mal angegebene Menge; sonst nicht berechnet. -/
theorem fracht_657_gdw (w : Wertung) (s m x : Nat) :
    frachtNachKonnossementCent w s m = some x ↔ w = .ja ∧ x = s * m := by
  cases w <;> simp [frachtNachKonnossementCent, eq_comm]

/-- Beispiel: 500 Einheiten zu 1,20 Euro ergeben 600 Euro; mit anderer abweichender Bestimmung wird nicht gerechnet. -/
theorem fracht_657_beispiele :
    frachtNachKonnossementCent (mengeEntscheidend .ja .ja .zusatz646) 120 500 = some 60000 ∧
      frachtNachKonnossementCent (mengeEntscheidend .ja .ja .andere) 120 500 = none := by decide

/-- § 657 Abs 2: Bestimmungen des Frachtvertrags, auf die wegen der Fracht verwiesen wird. -/
inductive Vertragsbestimmung657 where
  /-- Löschzeit. -/
  | loeschzeit
  /-- Überliegezeit. -/
  | ueberliegezeit
  /-- Liegegeld. -/
  | liegegeld
  /-- Eine andere Bestimmung. -/
  | andere
  deriving DecidableEq, Repr

/-- § 657 Abs 2: Wird wegen der Fracht auf den Frachtvertrag verwiesen, sind Löschzeit, Überliegezeit und Liegegeld nicht einbegriffen; für andere Bestimmungen und ohne solchen Verweis sagt der Satz nichts.

@key p657/abs2 -/
def einbegriffen657 (verweisWegenFracht : Wertung) (b : Vertragsbestimmung657) : Wertung :=
  match verweisWegenFracht, b with
  | .ja, .loeschzeit | .ja, .ueberliegezeit | .ja, .liegegeld => .nein
  | _, _ => .offen

/-- **Befund (§ 657 Abs 2):** Nicht einbegriffen sind genau Löschzeit, Überliegezeit und Liegegeld beim Verweis wegen der Fracht; nie `ja`. -/
theorem einbegriffen_657_gdw (v : Wertung) (b : Vertragsbestimmung657) :
    (einbegriffen657 v b = .nein ↔ v = .ja ∧ b ≠ .andere) ∧ einbegriffen657 v b ≠ .ja := by
  cases v <;> cases b <;> decide

/-- **Befund (§ 656 Abs 2 Z 1 und § 657 Abs 1 Satz 2):** Derselbe Zusatz nach § 646 nimmt die Vermutung weg, lässt aber die Mengenangabe für die Fracht entscheidend. -/
theorem zusatz_646_beide_seiten :
    vermutungUebernahme .empfaenger .masszahlGewicht ⟨.ja, .nein, .nein⟩ = .nein ∧ mengeEntscheidend .ja .ja .zusatz646 = .ja := by decide

end AustrianLawLean.UGB.KonnossementBeweisFrachtmenge
