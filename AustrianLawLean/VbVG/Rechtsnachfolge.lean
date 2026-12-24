import AustrianLawLean.Grundlagen.Wertung

/-!
# Rechtsnachfolge und Ausschluss des Rückgriffs (§§ 10 und 11 VbVG)

Fassung: RIS, geltende Fassung am 24. Dezember 2026. Verbandsverantwortlichkeitsgesetz (Gesetzesnummer `20004425`): § 10
(`NOR40071341`), § 11 (`NOR40071342`).

Materialien: RV 994 BlgNR 22. GP, S 30 (gelesen am 24. Dezember 2026): Unzulässig ist der Rückgriff ‚zunächst für Geldbußen; er
soll aber auch für alle anderen Rechtsfolgen aus diesem Bundesgesetz ausgeschlossen sein: also etwa für die Kosten von Weisungen
oder von im Rahmen der Diversion erbrachte Leistungen oder für Verteidigungskosten‘.

Zitate:
* **§ 10 VbVG:**
  * § 10 Abs 1 Satz 1 VbVG: „Werden die Rechte und Verbindlichkeiten des Verbandes im Wege der Gesamtrechtsnachfolge auf einen anderen Verband übertragen, so treffen die in diesem Bundesgesetz vorgesehenen Rechtsfolgen den Rechtsnachfolger.“
  * § 10 Abs 1 Satz 2 VbVG: „Über den Rechtsvorgänger verhängte Rechtsfolgen wirken auch für den Rechtsnachfolger.“
  * § 10 Abs 2 VbVG: „Der Gesamtrechtsnachfolge ist Einzelrechtsnachfolge gleichzuhalten, wenn im Wesentlichen die selben Eigentumsverhältnisse am Verband bestehen und der Betrieb oder die Tätigkeit im Wesentlichen fortgeführt wird.“
  * § 10 Abs 3 Satz 1 VbVG: „Besteht mehr als ein Rechtsnachfolger, so kann eine über den Rechtsvorgänger verhängte Geldbuße gegen jeden Rechtsnachfolger vollstreckt werden.“
  * § 10 Abs 3 Satz 2 VbVG: „Andere Rechtsfolgen können einzelnen Rechtsnachfolgern zugeordnet werden, soweit dies deren Tätigkeitsbereich entspricht.“
* **§ 11 VbVG:**
  * § 11 VbVG: „Für Sanktionen und Rechtsfolgen, die den Verband auf Grund dieses Bundesgesetzes treffen, ist ein Rückgriff auf Entscheidungsträger oder Mitarbeiter ausgeschlossen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026: Rechtssätze zu §§ 10 und 11 VbVG: 0 Treffer. Volltextsuche „§ 11 VbVG“ 168 Treffer, gelesen die
folgenden Entscheidungen:
* **OGH 1Ob200/23b** (`ECLI:AT:OGH0002:2024:0010OB00200.23B.0408.000`, 8. April 2024): Sanktionen soll der Verband endgültig selbst
  tragen. Der Fall betraf einen Anspruch gegen die vertretende Rechtsanwaltskanzlei; dass jeder Rückgriff auf Entscheidungsträger
  und Mitarbeiter aus welchem Rechtsgrund immer ausgeschlossen ist, auch vertraglich, ist dort beiläufig und aus der Literatur
  übernommen. Gegen die Rechtsberatung: kein Ersatz der Geldbuße wegen Beratung zur Tat, möglich aber bei unterlassenem Hinweis auf
  tätige Reue oder die Kronzeugenregelung (§ 209a StPO).
* **OGH 12Os67/25g** (17. September 2025): „Gemäß § 11 VbVG“ ist ein Rückgriff auf den Entscheidungsträger ausgeschlossen; dieser ist
  deshalb nicht als Haftungsbeteiligter rechtsmittellegitimiert.
* **OLG Wien 30Bs389/25p** (19. Jänner 2026) und **18Bs1/25s** (22. April 2025): Das Verfahren endet nur, wenn der Verband ohne
  Gesamt- oder Einzelrechtsnachfolger aufhört zu bestehen; Insolvenz oder Löschung allein genügen nicht. Nicht berechnet.

## Befunde

* **Befund:** Die Firma kann Geldbuße, Kosten von Weisungen, Diversionsleistungen und Verteidigungskosten nicht von der Geschäftsführung
  oder von Mitarbeitern zurückholen (`vbvgRueckgriff_faelle`).
* **Befund:** Wird der Betrieb durch Kauf oder Pacht übertragen, trifft die Geldbuße den neuen Verband nur, wenn im Wesentlichen
  dieselben Eigentümer dahinterstehen und der Betrieb weitergeführt wird (`vbvgNachfolge_kriterien`).

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **„gegen jeden Rechtsnachfolger vollstreckt“ (Abs 3 Satz 1).** Ob die Geldbuße insgesamt nur einmal einbringlich ist, sagt der
  Wortlaut nicht; auch in den Erläuterungen ist nichts dazu gefunden worden. Das Modell rechnet keine Summe.

**Annahmen:** „im Wesentlichen die selben Eigentumsverhältnisse“ und die Fortführung von Betrieb oder Tätigkeit sind Wertungen.
Gesamtrechtsnachfolge und Einzelrechtsnachfolge werden an einen anderen Verband angenommen.

## Nicht modelliert

Die gesellschaftsrechtliche Frage, wann eine Gesamtrechtsnachfolge vorliegt; die Verjährung; Folgen für das Verfahren.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 10, 11 VbVG (Rechtsnachfolge, kein Rückgriff) | `vbvgNachfolge_kriterien`

namespace AustrianLawLean.VbVG.Rechtsnachfolge

open Grundlagen.Wertung

/-- Wie die Rechte und Verbindlichkeiten übergehen. -/
inductive Nachfolge where
  /-- Gesamtrechtsnachfolge auf einen anderen Verband (Abs 1). -/
  | gesamt
  /-- Einzelrechtsnachfolge (Abs 2): im Wesentlichen gleiche Eigentumsverhältnisse und Fortführung. -/
  | einzel (eigentumGleich betriebFortgefuehrt : Wertung)
  /-- Keine Nachfolge dieser Art. -/
  | keine
  deriving DecidableEq, Repr

/-- § 10 Abs 1 und 2: Treffen die Rechtsfolgen des Gesetzes den Rechtsnachfolger, und wirken schon verhängte für ihn?
    Bei Einzelrechtsnachfolge nur, wenn beide Merkmale vorliegen.
    @key 20004425/p10/abs1/satz1, 20004425/p10/abs1/satz2, 20004425/p10/abs2 -/
def vbvgTrifftNachfolger : Nachfolge → Wertung
  | .gesamt => .ja
  | .einzel eigentum betrieb => Wertung.und eigentum betrieb
  | .keine => .nein

/-- § 10 Abs 3 Satz 1 (mit Abs 1): Kann die über den Vorgänger verhängte Geldbuße gegen diesen Nachfolger vollstreckt werden?
    Bei mehreren Nachfolgern gegen jeden.
    @key 20004425/p10/abs3/satz1 -/
def vbvgGeldbusseVollstreckbar (anzahlNachfolger : Nat) (n : Nachfolge) : Wertung :=
  if anzahlNachfolger = 0 then .nein else vbvgTrifftNachfolger n

/-- § 10 Abs 3 Satz 2: Kann eine andere Rechtsfolge einem einzelnen Nachfolger zugeordnet werden? Nur bei mehreren Nachfolgern und soweit
    sie dessen Tätigkeitsbereich entspricht (Wertung).
    @key 20004425/p10/abs3/satz2 -/
def vbvgFolgeZuordenbar (anzahlNachfolger : Nat) (entsprichtTaetigkeit : Wertung) : Wertung :=
  if anzahlNachfolger < 2 then .nein else entsprichtTaetigkeit

/-- Wen der Verband in Anspruch nehmen will. -/
inductive Gegner where
  | entscheidungstraeger
  | mitarbeiter
  /-- etwa eine Beraterin oder ein Berater; § 11 nennt sie nicht. -/
  | sonstige
  deriving DecidableEq, Repr

/-- Ergebnis zum Rückgriff. -/
inductive Rueckgriff where
  | ausgeschlossen
  /-- § 11 schließt nichts aus; ob ein Anspruch besteht, regelt er nicht. -/
  | nichtNachParagraph11
  deriving DecidableEq, Repr

/-- Worum es beim Anspruch der Firma geht. -/
inductive Anspruchsgegenstand where
  | verbandsgeldbusse
  /-- Kosten der Befolgung von Weisungen. -/
  | weisungskosten
  /-- Im Rahmen der Diversion erbrachte Leistungen. -/
  | diversionsleistung
  | verteidigungskosten
  /-- Eine andere Rechtsfolge, die die Firma auf Grund dieses Gesetzes trifft. -/
  | andereRechtsfolge
  /-- Etwa Schadenersatz an Geschädigte oder Steuern: keine Folge nach dem VbVG. -/
  | andererSchaden
  deriving DecidableEq, Repr

/-- § 11 (mit den Materialien zu den Beispielen): Ausgeschlossen ist der Rückgriff auf Entscheidungsträger oder Mitarbeiter für
    Sanktionen und Rechtsfolgen, die den Verband auf Grund dieses Gesetzes treffen, etwa auch Weisungskosten, Diversionsleistungen und
    Verteidigungskosten (RV 994 BlgNR 22. GP S 30).
    @key 20004425/p11/t1 -/
def vbvgRueckgriff (gegen : Gegner) (was : Anspruchsgegenstand) : Rueckgriff :=
  match gegen with
  | .sonstige => .nichtNachParagraph11
  | _ => if was = .andererSchaden then .nichtNachParagraph11 else .ausgeschlossen

/-- **Satz (§ 10 Abs 2):** Beide Merkmale sind nötig; der bloße Betriebsübergang ohne gleiche Eigentümer genügt nicht. -/
theorem vbvgNachfolge_kriterien :
    vbvgTrifftNachfolger (.einzel .ja .ja) = .ja ∧ vbvgTrifftNachfolger (.einzel .nein .ja) = .nein ∧
    vbvgTrifftNachfolger (.einzel .ja .nein) = .nein ∧ vbvgTrifftNachfolger (.einzel .offen .ja) = .offen ∧
    vbvgTrifftNachfolger .gesamt = .ja ∧ vbvgTrifftNachfolger .keine = .nein := by
  decide

/-- **Satz (§ 10 Abs 3):** Gegen jeden von mehreren Nachfolgern; Zuordnung anderer Folgen nur bei mehreren. -/
theorem vbvgMehrere_nachfolger :
    vbvgGeldbusseVollstreckbar 3 .gesamt = .ja ∧ vbvgGeldbusseVollstreckbar 1 .gesamt = .ja ∧
    vbvgGeldbusseVollstreckbar 0 .gesamt = .nein ∧ vbvgFolgeZuordenbar 2 .ja = .ja ∧ vbvgFolgeZuordenbar 1 .ja = .nein ∧
    vbvgFolgeZuordenbar 2 .offen = .offen := by
  decide

/-- **Satz (§ 11):** Gegen Entscheidungsträger und Mitarbeiter kein Rückgriff für Buße, Weisungs-, Diversions- und Verteidigungskosten
    und andere Folgen; für andere Schäden sagt § 11 nichts. -/
theorem vbvgRueckgriff_faelle :
    vbvgRueckgriff .entscheidungstraeger .verbandsgeldbusse = .ausgeschlossen ∧
    vbvgRueckgriff .mitarbeiter .weisungskosten = .ausgeschlossen ∧ vbvgRueckgriff .mitarbeiter .diversionsleistung = .ausgeschlossen ∧
    vbvgRueckgriff .mitarbeiter .verteidigungskosten = .ausgeschlossen ∧ vbvgRueckgriff .mitarbeiter .andereRechtsfolge = .ausgeschlossen ∧
    vbvgRueckgriff .mitarbeiter .andererSchaden = .nichtNachParagraph11 ∧ vbvgRueckgriff .entscheidungstraeger .andererSchaden = .nichtNachParagraph11 ∧
    vbvgRueckgriff .sonstige .verbandsgeldbusse = .nichtNachParagraph11 := by
  decide

end AustrianLawLean.VbVG.Rechtsnachfolge
