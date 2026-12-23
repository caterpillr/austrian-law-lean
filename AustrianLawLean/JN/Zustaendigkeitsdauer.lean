import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.JN.Geltung

/-!
# Dauer der Zuständigkeit (§ 29 JN)

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, JN (Gesetzesnummer `10001697`): § 29 (`NOR12039775`).

§ 29 gilt in dieser Fassung seit 1. Jänner 1998. Davor galt (`NOR12020805`) mit anderem zweiten Satz.

Zitate:
* **§ 29 JN:**
  * § 29 Satz 1: „Jedes Gericht bleibt in Rechtssachen, welche rechtmäßigerweise bei demselben anhängig gemacht wurden, bis zu deren Beendigung zuständig, wenn sich auch die Umstände, welche bei Einleitung des Verfahrens für die Bestimmung der Zuständigkeit maßgebend waren, während des Verfahrens geändert hätten.“
  * § 29 Satz 2: „Dies gilt jedoch nicht von solchen Änderungen, auf Grund derer Personen Immunität genießen oder die Rechtssache dem Wirkungskreis der ordentlichen Gerichte entzogen ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage ‚JN §29‘ (Justiz, mit Text), 59 Treffer, die ersten 30 gelesen, abgerufen am 23. Dezember 2026. VwGH und VfGH: nicht abgefragt.
* OGH **RS0046060**: »Der Grundsatz des § 29 JN (perpetuatio fori) gilt nur für die Zuständigkeit, nicht aber für die Zulässigkeit des Rechtsweges. Deren nachträglicher Fortfall hat immer die Nichtigerklärung des gesamten Verfahrens und die Zurückweisung der Klage zur Folge. Dies gilt auch für das Rechtsmittelverfahren.«
* OGH **RS0119204** (seit der WGN 1997): »Seit der Novellierung des § 29 JN durch die WGN 1997 ist der Mangel der inländischen Gerichtsbarkeit grundsätzlich wie die unverzichtbare Unzuständigkeit zu behandeln.«
* OGH **RS0046119**: »§ 29 JN muß nicht bloß auf die Zuständigkeit des Gerichtes angewendet werden, in Ansehung dessen bei Einleitung des Verfahrens der gesetzlichen Zuständigkeitstatbestand erfüllt war, sondern auch auf die Zuständigkeit des Gerichtes, das eine Rechtssache nach bewirkter Delegation oder Zuständigkeitsübertragung gemäß § 111 JN zur Weiterführung übernommen hat.«
* OGH **RS0046077** (Pflegschaft): »Ist ein Gericht als Pflegschaftsgericht tätig geworden, so bleibt bis zum Abschluß des Verfahrens weiter seine Zuständigkeit bestehen, auch wenn sich die Tatsachen, die diese begründet haben, in der Folge ändern.«
* OGH **RS0007405** (Minderjährigenschutzabkommen, ein Staatsvertrag): »Die internationale Zuständigkeit muss im Zeitpunkt der Erlassung der Schutzmaßnahme gegeben sein. Eine perpetuatio fori tritt nicht ein.«

## Spannungen

**Wortlautfrage.** Satz 2 nennt Immunität und den Entzug aus dem Wirkungskreis der ordentlichen Gerichte. Nach RS0007405 bleibt die
Zuständigkeit dagegen nicht, wenn die inländische Gerichtsbarkeit nach einem Staatsvertrag wegfällt. Das Modell führt diesen Fall als
Eingabe und lässt ihn offen.

## Annahmen

Der Tag ist der Tag der Änderung; daneben zählt, seit wann die Sache anhängig ist. Die Übergangsbestimmung der WGN 1997 ist nicht gelesen:
Für Sachen, die vor 1998 anhängig wurden, und Änderungen danach steht das Ergebnis nur dann fest, wenn alte und neue Fassung gleich
entscheiden. Die Materialien sind nicht gelesen.

## Nicht modelliert

Die Übertragung der Pflegschaftssache nach § 111 JN (folgendes Paket) und die Zulässigkeit des Rechtsweges als solche (RS0046060).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 29 JN, OGH RS0046060, RS0119204, RS0007405 | `jn29_wohnsitzwechsel_bleibt`, `jn29_immunitaet_und_entzug_enden`, `jn29_gerichtsbarkeit_vor_und_nach_1998`

namespace AustrianLawLean.JN.Zustaendigkeitsdauer

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen (Datum)

/-- Was sich während des Verfahrens ändert. -/
inductive Aenderung where
  /-- Ein anderer Umstand, etwa Wohnsitz, Sitz oder Streitwert. -/
  | sonstigerUmstand
  /-- Eine Person erlangt Immunität. -/
  | immunitaet
  /-- Die Rechtssache wird dem Wirkungskreis der ordentlichen Gerichte entzogen. -/
  | entzogenOrdentlicheGerichte
  /-- Die Umstände, die die inländische Gerichtsbarkeit begründen, fallen weg (ohne Immunität). -/
  | inlaendischeGerichtsbarkeitEntfaellt
  deriving DecidableEq, Repr

/-- Ergebnis zur Fortdauer. -/
inductive Dauer where
  | bleibtZustaendig
  | endet
  /-- § 29 sagt dazu nichts. -/
  | nichtGeregelt
  | offen
  deriving DecidableEq, Repr

/-- § 29 in der geltenden Fassung (seit 1998). -/
def neueFassung : Aenderung → Dauer
  | .immunitaet => .endet
  | .entzogenOrdentlicheGerichte => .endet
  | .sonstigerUmstand => .bleibtZustaendig
  | .inlaendischeGerichtsbarkeitEntfaellt => .bleibtZustaendig

/-- § 29 in der Fassung bis 1997 (`NOR12020805`): Satz 2 nennt den Entzug aus der inländischen Gerichtsbarkeit, also auch die Immunität. -/
def alteFassung : Aenderung → Dauer
  | .immunitaet => .endet
  | .entzogenOrdentlicheGerichte => .endet
  | .inlaendischeGerichtsbarkeitEntfaellt => .endet
  | .sonstigerUmstand => .bleibtZustaendig

/-- § 29: Bleibt das Gericht nach der Änderung zuständig? `rechtmaessig` sagt, ob die Sache rechtmäßig bei ihm anhängig gemacht wurde;
    `abkommenEigenerZeitpunkt`, ob ein Staatsvertrag die internationale Zuständigkeit an einen späteren Zeitpunkt knüpft (RS0007405).
    @key p29/t1/satz1
    @key p29/t1/satz2 -/
def dauer (anhaengigSeit geaendertAm : Datum) (rechtmaessig abkommenEigenerZeitpunkt : Wertung) (a : Aenderung) : Dauer :=
  match rechtmaessig with
  | .nein => .nichtGeregelt
  | .offen => .offen
  | .ja =>
    if a = .inlaendischeGerichtsbarkeitEntfaellt ∧ abkommenEigenerZeitpunkt ≠ .nein then .offen
    else if Datum.lt geaendertAm Geltung.wgn1997 then alteFassung a
    else if Datum.lt anhaengigSeit Geltung.wgn1997 then (if alteFassung a = neueFassung a then neueFassung a else .offen)
    else neueFassung a

/-- Ein Umzug oder ein geänderter Streitwert beendet die Zuständigkeit nicht. -/
theorem jn29_wohnsitzwechsel_bleibt :
    dauer ⟨2025, 3, 3⟩ ⟨2026, 3, 3⟩ .ja .nein .sonstigerUmstand = .bleibtZustaendig ∧
      dauer ⟨1995, 3, 3⟩ ⟨1996, 3, 3⟩ .ja .nein .sonstigerUmstand = .bleibtZustaendig := by decide

/-- Immunität und Entzug aus dem Wirkungskreis der ordentlichen Gerichte beenden sie. -/
theorem jn29_immunitaet_und_entzug_enden :
    dauer ⟨2025, 3, 3⟩ ⟨2026, 3, 3⟩ .ja .nein .immunitaet = .endet ∧
      dauer ⟨2025, 3, 3⟩ ⟨2026, 3, 3⟩ .ja .nein .entzogenOrdentlicheGerichte = .endet := by decide

/-- Der Wegfall der inländischen Gerichtsbarkeit entscheidet sich vor und nach 1998 verschieden; dazwischen ist er offen. -/
theorem jn29_gerichtsbarkeit_vor_und_nach_1998 :
    dauer ⟨1997, 6, 1⟩ ⟨1997, 12, 31⟩ .ja .nein .inlaendischeGerichtsbarkeitEntfaellt = .endet ∧
      dauer ⟨1998, 1, 1⟩ ⟨1998, 1, 1⟩ .ja .nein .inlaendischeGerichtsbarkeitEntfaellt = .bleibtZustaendig ∧
      dauer ⟨1997, 12, 31⟩ ⟨1998, 1, 1⟩ .ja .nein .inlaendischeGerichtsbarkeitEntfaellt = .offen := by decide

/-- Auch nach der alten Fassung beenden Immunität und Entzug aus den ordentlichen Gerichten die Zuständigkeit. -/
theorem jn29_alte_fassung_entzug :
    dauer ⟨1995, 3, 3⟩ ⟨1996, 3, 3⟩ .ja .nein .immunitaet = .endet ∧
      dauer ⟨1995, 3, 3⟩ ⟨1996, 3, 3⟩ .ja .nein .entzogenOrdentlicheGerichte = .endet := by decide

/-- Ein Staatsvertrag mit eigenem Zeitpunkt und eine offene Frage danach lassen den Wegfall offen, andere Änderungen nicht. -/
theorem jn29_abkommen_offen :
    dauer ⟨2025, 3, 3⟩ ⟨2026, 3, 3⟩ .ja .ja .inlaendischeGerichtsbarkeitEntfaellt = .offen ∧
      dauer ⟨2025, 3, 3⟩ ⟨2026, 3, 3⟩ .ja .offen .inlaendischeGerichtsbarkeitEntfaellt = .offen ∧
      dauer ⟨2025, 3, 3⟩ ⟨2026, 3, 3⟩ .ja .ja .sonstigerUmstand = .bleibtZustaendig := by decide

/-- War die Anhängigmachung nicht rechtmäßig, sagt § 29 nichts; ist das offen, bleibt das Ergebnis offen. -/
theorem jn29_nur_bei_rechtmaessiger_anhaengigkeit (a : Aenderung) (s g : Datum) (w : Wertung) :
    dauer s g .nein w a = .nichtGeregelt ∧ dauer s g .offen w a = .offen := by
  simp [dauer]

end AustrianLawLean.JN.Zustaendigkeitsdauer
