import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.DatumZurueck
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Mutterschutz: Beschäftigungsverbot, Kündigungsschutz, Karenz, Elternteilzeit (§§ 3, 5, 10, 15, 15a, 15h MSchG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026. MSchG 1979 § 3 (`NOR40262510`), § 5 (`NOR40057689`),
§ 10 (`NOR40178133`), § 15 (`NOR40255811`), § 15a (`NOR40255812`), § 15h (`NOR40255815`),
§ 15i (`NOR40255816`), § 15j (`NOR40178140`). § 15b (`NOR40255813`, geltende Fassung am 25. Dezember 2026).

Zitate:
* **§ 3 Abs 1 MSchG:** „Werdende Mütter dürfen in den letzten acht Wochen vor der voraussichtlichen
  Entbindung (Achtwochenfrist) nicht beschäftigt werden.“
* **§ 3 Abs 2 Satz 2 MSchG:** „Erfolgt die Entbindung früher oder später als im Zeugnis angegeben, so
  verkürzt oder verlängert sich diese Frist entsprechend.“
* **§ 3 Abs 3 Satz 1 MSchG:** „Über die Achtwochenfrist (Abs. 1) hinaus darf eine werdende Mutter auch
  dann nicht beschäftigt werden, wenn nach einem von ihr vorgelegten fachärztlichen Zeugnis Leben oder
  Gesundheit von Mutter oder Kind bei Fortdauer der Beschäftigung gefährdet wäre.“
* **§ 5 Abs 1 MSchG:** „Dienstnehmerinnen dürfen bis zum Ablauf von acht Wochen nach ihrer Entbindung
  nicht beschäftigt werden. Bei Frühgeburten, Mehrlingsgeburten oder Kaiserschnittentbindungen beträgt
  diese Frist mindestens zwölf Wochen. Ist eine Verkürzung der Achtwochenfrist (§ 3 Abs. 1) vor der
  Entbindung eingetreten, so verlängert sich die Schutzfrist nach der Entbindung im Ausmaß dieser
  Verkürzung, höchstens jedoch auf 16 Wochen.“
* **§ 10 Abs 1 MSchG:** „Dienstnehmerinnen kann während der Schwangerschaft und bis zum Ablauf von vier
  Monaten nach der Entbindung rechtswirksam nicht gekündigt werden, es sei denn, daß dem Dienstgeber die
  Schwangerschaft beziehungsweise Entbindung nicht bekannt ist.“
* **§ 10 Abs 1a Satz 1 MSchG:** „Eine Kündigung ist bis zum Ablauf von vier Wochen nach einer erfolgten
  Fehlgeburt rechtsunwirksam.“
* **§ 10 Abs 2 Satz 1 MSchG:** „Eine Kündigung ist auch rechtsunwirksam, wenn die Schwangerschaft
  beziehungsweise Entbindung dem Dienstgeber binnen fünf Arbeitstagen nach Ausspruch der Kündigung, bei
  schriftlicher Kündigung binnen fünf Arbeitstagen nach deren Zustellung, bekanntgegeben wird.“
* **§ 10 Abs 3 MSchG (Auszug):** „Abweichend von den Abs. 1 und 2 kann eine Kündigung rechtswirksam
  ausgesprochen werden, wenn vorher die Zustimmung des Gerichts eingeholt wurde. […] Die Zustimmung zur
  Kündigung ist nur dann zu erteilen, wenn der Dienstgeber das Dienstverhältnis wegen einer Einschränkung
  oder Stillegung des Betriebes oder der Stillegung einzelner Betriebsabteilungen nicht ohne Schaden für
  den Betrieb weiter aufrechterhalten kann oder wenn sich die Dienstnehmerin in der Tagsatzung zur
  mündlichen Streitverhandlung nach Rechtsbelehrung der Parteien durch den Vorsitzenden über den
  Kündigungsschutz nach diesem Bundesgesetz mit der Kündigung einverstanden erklärt.“
* **§ 10 Abs 6 MSchG:** „Eine entgegen den Abs. 1 bis 4 ausgesprochene Kündigung ist rechtsunwirksam.“
* **§ 15 Abs 1 Satz 1 MSchG:** „Der Dienstnehmerin ist auf ihr Verlangen im Anschluss an die Frist des
  § 5 Abs. 1 und 2 Karenz gegen Entfall des Arbeitsentgelts bis zum Ablauf des 22. Lebensmonats des
  Kindes, soweit im Folgenden nicht anderes bestimmt ist, zu gewähren, wenn sie mit dem Kind im
  gemeinsamen Haushalt lebt.“
* **§ 15 Abs 1a Satz 1 MSchG:** „Abweichend von Abs. 1 hat die Dienstnehmerin Anspruch auf Karenz bis zur
  Vollendung des 24. Lebensmonats des Kindes, wenn sie im Zeitpunkt der Meldung alleinerziehend ist.“
* **§ 15 Abs 2 MSchG:** „Die Karenz muss mindestens zwei Monate betragen.“
* **§ 15 Abs 3a MSchG:** „Hat der andere Elternteil keinen Anspruch auf Karenz und meldet die Dienstnehmerin den
  Karenzantritt frühestens nach Ablauf von zwei Monaten ab Ende der Frist gem. § 5 Abs. 1, verlängert sich der
  Karenzanspruch bis zum Ablauf des 24. Lebensmonats des Kindes.“ (§ 2 Abs 5a VKG regelt dasselbe für den Vater.)
* **§ 15b Abs 1 MSchG (Auszug):** „Die Dienstnehmerin kann mit dem Dienstgeber vereinbaren, dass sie drei Monate ihrer
  Karenz aufschiebt und bis zum Ablauf des siebenten Lebensjahres des Kindes verbraucht“
* **§ 15a Abs 1 Satz 1 bis 3 MSchG:** „Die Karenz kann zweimal mit dem Vater geteilt werden. Teilen die
  Eltern die Karenz, so verlängert sich der Karenzanspruch bis zum Ablauf des 24. Lebensmonats des
  Kindes. Jeder Teil der Karenz der Dienstnehmerin muss mindestens zwei Monate betragen.“
* **§ 15h Abs 1 MSchG (Auszug):** „Die Dienstnehmerin hat im Zeitraum bis zum Ablauf des achten
  Lebensjahres des Kindes einen Anspruch auf Teilzeitbeschäftigung im Ausmaß von höchstens sieben
  Jahren. […] Der Anspruch besteht nur dann, wenn 1. das Dienstverhältnis zum Zeitpunkt des Antritts der
  Teilzeitbeschäftigung ununterbrochen drei Jahre gedauert hat, 2. die Dienstnehmerin zu diesem
  Zeitpunkt in einem Betrieb (§ 34 Arbeitsverfassungsgesetz – ArbVG, BGBl. Nr. 22/1974) mit mehr als 20
  Dienstnehmern und Dienstnehmerinnen beschäftigt ist und 3. die wöchentliche Normalarbeitszeit um
  mindestens 20 vH reduziert wird und zwölf Stunden nicht unterschreitet (Bandbreite). […] Dienstnehmerinnen
  haben während eines Lehrverhältnisses keinen Anspruch auf Teilzeitbeschäftigung.“
* **§ 15i MSchG:** „Die Dienstnehmerin, die keinen Anspruch auf Teilzeitbeschäftigung nach § 15h Abs. 1
  oder 4 oder diesen Anspruch bereits ausgeschöpft hat, kann mit dem Dienstgeber im Zeitraum bis zum
  Ablauf des achten Lebensjahres des Kindes eine Teilzeitbeschäftigung einschließlich Beginn, Dauer,
  Ausmaß und Lage vereinbaren, bei der die wöchentliche Normalarbeitszeit um mindestens 20 vH reduziert
  wird und zwölf Stunden nicht unterschreitet (Bandbreite).“
* **§ 15j Abs 1 MSchG:** „Voraussetzung für die Inanspruchnahme einer Teilzeitbeschäftigung nach den
  §§ 15h und 15i ist, dass die Dienstnehmerin mit dem Kind im gemeinsamen Haushalt lebt oder eine
  Obsorge nach den §§ 177 Abs. 4 oder 179 des Allgemeinen bürgerlichen Gesetzbuchs, JGS Nr. 946/1811,
  gegeben ist und sich der Vater nicht gleichzeitig in Karenz befindet.“
* **§ 15j Abs 10 MSchG:** „Kommt es zu einer Vereinbarung über ein Teilzeitmodell außerhalb der
  Bandbreite, liegt dennoch eine Teilzeitbeschäftigung im Sinne des § 15h oder § 15i vor.“
* **§ 15j Abs 3 und 4 MSchG:** „In diesem Fall hat die Dienstnehmerin dies dem Dienstgeber einschließlich Dauer,
  Ausmaß und Lage der Teilzeitbeschäftigung schriftlich bis zum Ende der Frist nach § 5 Abs. 1 bekannt zu geben.“
  „Beabsichtigt die Dienstnehmerin die Teilzeitbeschäftigung zu einem späteren Zeitpunkt anzutreten, hat sie dies dem
  Dienstgeber einschließlich Beginn, Dauer, Ausmaß und Lage der Teilzeitbeschäftigung schriftlich spätestens drei Monate
  vor dem beabsichtigten Beginn bekannt zu geben.“ „Beträgt jedoch der Zeitraum zwischen dem Ende der Frist gemäß § 5
  Abs. 1 und dem Beginn der beabsichtigten Teilzeitbeschäftigung weniger als drei Monate, so hat die Dienstnehmerin die
  Teilzeitbeschäftigung schriftlich bis zum Ende der Frist nach § 5 Abs. 1 bekannt zu geben.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 6. Dezember 2026 beim Gericht `Justiz`: `ris.py judikatur "MuttSchG §5"` (22 Treffer),
`"MuttSchG §3"` (35 Treffer) und `"MuttSchG §10"` (62 Treffer). Unter dem Kurztitel „MSchG“ liefert das RIS das
Markenschutzgesetz; die Rechtssätze zum Mutterschutzgesetz stehen unter dem alten Kurztitel „MuttSchG“. Die
früher hier genannten Abfragen (`"MSchG §10"` u. a.) lieferten nur das Markenschutzgesetz oder nichts.
* **OGH RS0106549** (10ObS2248/96b, 10ObS2249/96z, 10ObS41/99y): »Die Berechnung der Schutzfrist ist jeweils
  so vorzunehmen, daß die Verkürzung der Schutzfrist vor der Geburt (§ 3 Abs 1) zu den in § 5 Abs 1 Sätze 1
  und 2 MSchG angeführten Fristen hinzuzurechnen ist, wobei die Höchstdauer nach der Entbindung mit 16
  Wochen begrenzt ist.« Danach rechnet `schutzfristNachWochen`.
* **OGH RS0106550, RS0106548, RS0070615** (Verlängerung nur im Ausmaß der Verkürzung, höchstens 16
  Wochen; Freistellung nach § 3 Abs 3): siehe `MSchG/Schutzfristen`, wo die Rechtssätze im Wortlaut stehen.
* Zum Kündigungsschutz (§ 10) und zum Entlassungsschutz (§ 12) siehe `MSchG/Entlassungsschutz`; die dort
  gelesenen Rechtssätze zu § 10 Abs 1 bis 3 gelten auch für `kuendigung`.

* **OGH RS0052728** (4 Ob 18/83, zuletzt 9 ObA 43/25a; Rechtssatz und Beisätze gelesen): Der Kündigungs- und Entlassungsschutz des Mutterschutzgesetzes schränkt die
  Auflösung in der Probezeit nicht ein; die Auflösung wegen Schwangerschaft verstößt aber gegen das Gleichbehandlungsgesetz (Beisatz zu 9 ObA 4/05m). Danach rechnet `aufloesung`.

## Spannungen

### Nachweis der Schwangerschaft: nach dem Wortlaut gleichzeitig, nach dem Rechtssatz nicht notwendig gleichzeitig
**Art:** Einschränkung

**Wortlaut:** § 10 Abs 2 Satz 3 MSchG: „Wendet die Dienstnehmerin die Schwangerschaft beziehungsweise Entbindung innerhalb der Fünftagefrist ein, so hat sie gleichzeitig durch eine Bestätigung des Arztes die Schwangerschaft oder die Vermutung der Schwangerschaft nachzuweisen oder die Geburtsurkunde des Kindes vorzuweisen.“ (`NOR40178133`)

**Rechtsprechung:** OGH RS0111397 (9ObA303/98v, ECLI:AT:OGH0002:1998:RS0111397): »Die Bekanntgabe der Schwangerschaft besteht daher aus zwei Schritten, deren kumulative Erfüllung ein Erfordernis für den Eintritt des Kündigungsschutzes nach § 10 Abs 2 MSchG ist, wobei beide Schritte nicht gleichzeitig gesetzt werden müssen.«

**Modell:** Den Nachweis prüft das Modell nicht; `kuendigung` entscheidet allein nach der Mitteilung. Der Unterschied ist in `Fragen.Mutterschutz.frage_entlassung` genannt.

## Befunde

* **Kündigung in der Schwangerschaft (`kuendigung_schwangere_unwirksam`,
  `kuendigung_nach_entbindung_unwirksam`):** Ist dem Dienstgeber die Schwangerschaft (oder die
  Entbindung) bekannt, ist eine Kündigung ohne vorherige Zustimmung des Gerichts rechtsunwirksam, und
  zwar in der Schwangerschaft und bis vier Monate nach der Entbindung (weniger als vier abgelaufene Monatsfristen,
  `nach_vier_monaten_kein_schutz`).
* **Nachmeldung rettet (`nachmeldung_rettet`):** Auch wenn der Dienstgeber nichts wusste, wird die
  Kündigung rechtsunwirksam, wenn die Schwangerschaft binnen fünf Arbeitstagen bekanntgegeben wird
  (§ 10 Abs 2).
* **Gesamtschutzfrist 16 Wochen und mehr (`gesamtschutzfrist_normal`, `gesamtschutzfrist_spaet`):** Bei
  einer normalen Geburt zum Termin oder höchstens acht Wochen früher addieren sich die Fristen vor und
  nach der Entbindung zu 16 Wochen: Kommt das Kind früher, verlängert sich die Frist danach um die
  Verkürzung (höchstens 16 Wochen nach der Geburt). Kommt das Kind später (§ 3 Abs 2 Satz 2: die Frist
  verlängert sich entsprechend), ist die Frist vor der Geburt länger und die Gesamtfrist wird um diese
  Wochen länger als 16 (`gesamtschutzfrist_spaet`); eine Kürzung nach der Geburt sieht § 5 nicht vor.
* **Elternteilzeit nur mit Voraussetzungen (`teilzeit_ohne_drei_jahre_kein_anspruch`,
  `teilzeit_ohne_20_dn_kein_anspruch`, `teilzeit_ohne_bandbreite_kein_anspruch`,
  `teilzeit_ohne_drei_jahre_nur_vereinbarung`, `teilzeit_ohne_haushalt_ausgeschlossen`):** Ohne drei
  Jahre Dienstverhältnis, ohne mehr als 20 Dienstnehmer im Betrieb (oder als Lehrling) gibt es nach § 15h
  keinen Rechtsanspruch; möglich bleibt die Vereinbarung nach § 15i, sofern die Voraussetzungen von
  § 15i und § 15j Abs 1 vorliegen. Fehlt der gemeinsame Haushalt oder die Obsorge, ist der Vater
  gleichzeitig in Karenz (§ 15j Abs 1 gilt für §§ 15h und 15i) oder ist das Kind zu alt (acht Jahre
  vollendet), gibt es weder Rechtsanspruch noch Vereinbarung (`.ausgeschlossen`). Außerhalb der Bandbreite
  gibt es keinen Rechtsanspruch, eine Vereinbarung zählt aber trotzdem als Elternteilzeit (§ 15j Abs 10).
* **Karenz länger bei Teilung (`karenz_geteilt_laenger`):** 22 Lebensmonate allein, 24 bei Teilung mit dem
  anderen Elternteil oder als Alleinerziehende. Bis 24 reicht sie auch ohne beides, wenn der andere Elternteil keinen
  Anspruch hat und spät genug gemeldet wird (`karenz_ohne_anderen_anspruch`, § 15 Abs 3a).

**Annahmen (Elternteilzeit):** Es gilt das geltende Recht für Kinder unter acht Jahren (die Stichtage des § 40 Abs 16,
21 und 26 sind für sie erfüllt) und ein privates Arbeitsverhältnis (§ 23 Abs 16 nimmt öffentlich-rechtliche
Dienstnehmerinnen von §§ 15i, 15j Abs 10, 15k und 15p aus). „Spätestens drei Monate vor“ einem Tag: beide Zählungen
(`vorEndeStichtage`), dazwischen offen.

**Annahmen:** Zeiten sind ganze Wochen bzw. Monate; „bis zum Ablauf von vier Monaten“ heißt: weniger als
vier Monate seit der Entbindung nach § 902 Abs 2 ABGB, also einschließlich des Tages, der dem Entbindungstag
entspricht (`Lage.nachEntbindung m`: `m` Monatsfristen sind schon abgelaufen, siehe
`Schutzfristen.volleMonateSeit`). Arbeitstage und Zustellung sind nicht modelliert; ob die
Bekanntgabe rechtzeitig war, ist ein Parameter.

## Nicht modelliert

* Die Betriebsstilllegung ohne Gerichtszustimmung (§ 10 Abs 3 Satz 4: nach der Stilllegung des Betriebes
  ist eine Zustimmung des Gerichts nicht erforderlich).
* Entlassungsschutz (§ 12), Verwendungswechsel (§§ 4, 6), Wochengeld, Beschäftigungsverbote nach der
  Entbindung bei Arbeitsunfähigkeit (§ 5 Abs 2), Ruhezeiten und Stillzeit.
* Die Freistellung nach § 3 Abs 3 vor der Entbindung (OGH RS0070615: dann keine Verlängerung nach der
  Entbindung; `Schutzfristen.verkuerzungTage`) und die tagesgenaue Rechnung (`MSchG/Schutzfristen`).
* Meldefristen der Karenz (§ 15 Abs 3), die aufgeschobene Karenz außer den Fristen des § 15b Abs 1 (`VKG.Karenz.aufschiebenMoeglich`), Karenz der Adoptiv- und
  Pflegemutter (§ 15c), Teilzeit bei Kinderbetreuung im Einzelnen (§ 15j Abs 2 bis 10), die
  Ausschöpfung des Anspruchs nach § 15h (§ 15i), das Höchstausmaß bei Schuleintritt nach dem siebten Lebensjahr als Eingabe.
* Der Kündigungsschutz bei Karenz (§ 15 Abs 4) und Teilzeit (§ 15n), siehe `MSchG/KarenzSchutz`, und die Kündigung im
  zweiten Lebensjahr (Abs 4 von § 10).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 3, 5, 10, 15, 15a, 15h, 15i, 15j MSchG | `kuendigung_schwangere_unwirksam`, `kuendigung_nach_entbindung_unwirksam`, `nachmeldung_rettet`, `gesamtschutzfrist_normal`, `gesamtschutzfrist_spaet`, `teilzeit_ohne_drei_jahre_kein_anspruch`, `teilzeit_ohne_haushalt_ausgeschlossen`

namespace AustrianLawLean.MSchG.Mutterschutz

/-! ## Beschäftigungsverbote (§§ 3, 5) -/

/-- § 3 Abs 1 und 3 MSchG: Darf die werdende Mutter beschäftigt werden? `wochenBisEntbindung`:
    Wochen bis zur voraussichtlichen Entbindung; `freistellungszeugnis`: fachärztliches Zeugnis nach
    Abs 3 (Gefährdung von Leben oder Gesundheit). Das Ergebnis ist `true` bei **Beschäftigungsverbot**. -/
def beschaeftigungsverbotVorGeburt (wochenBisEntbindung : Nat) (freistellungszeugnis : Bool) : Bool :=
  decide (wochenBisEntbindung ≤ 8) || freistellungszeugnis

/-- § 3 Abs 1 mit Abs 2 Satz 2: Dauer der Achtwochenfrist, die tatsächlich vor der Entbindung lag,
    wenn die Entbindung `wochenFrueher` Wochen vor dem voraussichtlichen Termin erfolgte
    (die Frist verkürzt sich entsprechend). -/
def fristVorWochen (wochenFrueher : Nat) : Nat := 8 - min 8 wochenFrueher

/-- § 5 Abs 1 MSchG mit OGH RS0106549: Schutzfrist nach der Entbindung in Wochen. `besonders`: Früh-,
    Mehrlings- oder Kaiserschnittgeburt (mindestens zwölf Wochen statt acht); `verkuerzung`: um wie viele
    Wochen sich die Achtwochenfrist vor der Entbindung verkürzt hat. Die Verkürzung wird zu der Frist der
    Sätze 1 und 2 hinzugerechnet, höchstens 16 Wochen. (Der Wortlaut allein lässt offen, wozu die
    Verkürzung hinzukommt.) -/
def schutzfristNachWochen (besonders : Bool) (verkuerzung : Nat) : Nat :=
  min 16 ((if besonders then 12 else 8) + verkuerzung)

/-- § 3 Abs 1 mit Abs 2 Satz 2: Dauer der Frist vor der Entbindung, wenn die Entbindung `wochenSpaeter`
    Wochen nach dem im Zeugnis angegebenen Termin erfolgt (die Frist verlängert sich entsprechend). -/
def fristVorWochenSpaeter (wochenSpaeter : Nat) : Nat := 8 + wochenSpaeter

/-- Befund: Bei einer normalen Geburt (keine Früh-, Mehrlings- oder Kaiserschnittgeburt) zum Termin oder
    höchstens acht Wochen früher ergeben die Fristen vor und nach der Geburt 16 Wochen. -/
theorem gesamtschutzfrist_normal (frueher : Nat) (h : frueher ≤ 8) :
    fristVorWochen frueher + schutzfristNachWochen false frueher = 16 := by
  unfold schutzfristNachWochen fristVorWochen
  simp only [Bool.false_eq_true, ite_false]
  omega

/-- Befund (§ 3 Abs 2 Satz 2, § 5 Abs 1): Kommt das Kind `s` Wochen nach dem Termin, verlängert sich die
    Frist davor um `s`, die Frist danach bleibt bei acht Wochen: Insgesamt 16 plus `s` Wochen, mehr als
    16. -/
theorem gesamtschutzfrist_spaet (s : Nat) :
    fristVorWochenSpaeter s + schutzfristNachWochen false 0 = 16 + s := by
  simp [fristVorWochenSpaeter, schutzfristNachWochen]
  omega

/-- Beispiele: jeder Zweig kommt vor. -/
example :
    beschaeftigungsverbotVorGeburt 8 false = true ∧ beschaeftigungsverbotVorGeburt 9 false = false ∧
    beschaeftigungsverbotVorGeburt 20 true = true ∧
    schutzfristNachWochen false 0 = 8 ∧ schutzfristNachWochen false 3 = 11 ∧
    schutzfristNachWochen true 0 = 12 ∧ schutzfristNachWochen true 3 = 15 ∧
    schutzfristNachWochen true 6 = 16 ∧ schutzfristNachWochen false 12 = 16 ∧
    fristVorWochenSpaeter 2 + schutzfristNachWochen false 0 = 18 := by
  decide

/-! ## Kündigungsschutz (§ 10) -/

/-- In welcher Lage ist die Dienstnehmerin zum Zeitpunkt der Kündigung? -/
inductive Lage where
  | schwanger
  /-- Zahl der Monatsfristen (§ 902 Abs 2 ABGB) seit der Entbindung, die am Tag der Kündigung schon
      abgelaufen sind (`Schutzfristen.volleMonateSeit`). -/
  | nachEntbindung (monate : Nat)
  /-- Zahl der Wochenfristen seit der Fehlgeburt, die am Tag der Kündigung schon abgelaufen sind (der Tag, der
      dem Tag der Fehlgeburt nach vier Wochen entspricht, ist noch geschützt, § 902 Abs 2 ABGB). -/
  | nachFehlgeburt (wochen : Nat)
  /-- Weder schwanger noch in den genannten Fristen. -/
  | sonst
  deriving DecidableEq, Repr

/-- Der Sonderkündigungsschutz nach § 10 Abs 1 und 1a, ohne die Frage der Kenntnis. -/
def inSchutzfrist : Lage → Bool
  | .schwanger => true
  | .nachEntbindung m => decide (m < 4)
  | .nachFehlgeburt w => decide (w < 4)
  | .sonst => false

/-- Folge einer Kündigung durch den Dienstgeber nach § 10 MSchG. -/
inductive Kuendigung where
  /-- Kein Sonderkündigungsschutz nach § 10: andere Kündigungsbeschränkungen bleiben
      unberücksichtigt. -/
  | keinSonderschutz
  /-- Geschützt, aber dem Dienstgeber war die Schwangerschaft (Entbindung) nicht bekannt und sie wurde
      nicht rechtzeitig nachgemeldet (Abs 1, 2). -/
  | wirksamOhneKenntnis
  /-- Rechtsunwirksam (Abs 1, 1a, 2, 6). -/
  | rechtsunwirksam
  /-- Rechtswirksam, weil vorher die Zustimmung des Gerichts eingeholt wurde (Abs 3). -/
  | wirksamMitGerichtszustimmung
  deriving DecidableEq, Repr

/-- § 10 Abs 1 bis 3 und 6 MSchG. `kenntnis`: dem Dienstgeber ist die Schwangerschaft bzw. Entbindung
    bekannt; `nachgemeldet`: sie wird binnen fünf Arbeitstagen nach Ausspruch (Zustellung) bekanntgegeben
    (Abs 2); `zustimmung`: das Gericht hat der Kündigung vorher zugestimmt (Abs 3). Nach einer
    Fehlgeburt gilt Abs 1a ohne Voraussetzung der Kenntnis. -/
def kuendigung (lage : Lage) (kenntnis nachgemeldet zustimmung : Bool) : Kuendigung :=
  if !inSchutzfrist lage then .keinSonderschutz
  else
    let fehlgeburt := match lage with | .nachFehlgeburt _ => true | _ => false
    if !(fehlgeburt || kenntnis || nachgemeldet) then .wirksamOhneKenntnis
    else if zustimmung then .wirksamMitGerichtszustimmung
    else .rechtsunwirksam

/-- Befund: Eine Schwangere, deren Schwangerschaft dem Dienstgeber bekannt ist, kann ohne vorherige
    Zustimmung des Gerichts nicht wirksam gekündigt werden. -/
theorem kuendigung_schwangere_unwirksam : kuendigung .schwanger true false false = .rechtsunwirksam := by
  decide

/-- Befund (§ 10 Abs 1): Ebenso unwirksam ist die Kündigung in den ersten vier Monaten nach der
    Entbindung (weniger als vier abgelaufene Monatsfristen seit der Entbindung), wenn dem Dienstgeber die Entbindung
    bekannt ist und das Gericht nicht vorher zugestimmt hat. -/
theorem kuendigung_nach_entbindung_unwirksam (m : Nat) (h : m < 4) :
    kuendigung (.nachEntbindung m) true false false = .rechtsunwirksam := by
  simp [kuendigung, inSchutzfrist, h]

/-- Befund (§ 10 Abs 2): Wusste der Dienstgeber nichts, wird die Kündigung rechtsunwirksam, wenn die
    Schwangerschaft rechtzeitig nachgemeldet wird (ohne gerichtliche Zustimmung). -/
theorem nachmeldung_rettet (l : Lage) (h : inSchutzfrist l = true) :
    kuendigung l false true false = .rechtsunwirksam := by
  simp [kuendigung, h]

/-- Befund (Abs 1): Mit Ablauf von vier Monaten nach der Entbindung ist der Sonderschutz vorbei. -/
theorem nach_vier_monaten_kein_schutz (m : Nat) (h : 4 ≤ m) (k n z : Bool) :
    kuendigung (.nachEntbindung m) k n z = .keinSonderschutz := by
  have : ¬ m < 4 := by omega
  simp [kuendigung, inSchutzfrist, this]

/-- Beispiele zur Nicht-Leerheit: jeder Ausgang kommt vor. -/
example :
    kuendigung .schwanger true false false = .rechtsunwirksam ∧
    kuendigung .schwanger false false false = .wirksamOhneKenntnis ∧
    kuendigung .schwanger false true false = .rechtsunwirksam ∧
    kuendigung (.nachEntbindung 3) true false true = .wirksamMitGerichtszustimmung ∧
    kuendigung (.nachEntbindung 4) true false false = .keinSonderschutz ∧
    kuendigung (.nachFehlgeburt 2) false false false = .rechtsunwirksam ∧
    kuendigung (.nachFehlgeburt 4) true false false = .keinSonderschutz ∧
    kuendigung .sonst true true false = .keinSonderschutz := by
  decide

/-! ## Lösung in der Probezeit und freie Dienstnehmerinnen -/

/-- Wie `kuendigung`, aber mit der Lösung in der Probezeit: Sie ist nach OGH RS0052728 kein Fall des besonderen Kündigungsschutzes (die Anfechtung nach dem
    Gleichbehandlungsgesetz bleibt, `GlBG.Beendigung`). -/
def aufloesung (inProbezeit : Bool) (lage : Lage) (kenntnis nachgemeldet zustimmung : Bool) : Kuendigung :=
  if inProbezeit then .keinSonderschutz else kuendigung lage kenntnis nachgemeldet zustimmung

/-- Befund: In der Probezeit gibt es nach RS0052728 keinen Sonderschutz, auch nicht bei bekannter Schwangerschaft. -/
theorem probezeit_kein_sonderschutz (l : Lage) (k n z : Bool) : aufloesung true l k n z = .keinSonderschutz := rfl

/-- § 10 Abs 8 MSchG: Kann eine freie Dienstnehmerin (§ 4 Abs 4 ASVG) die Kündigung anfechten? Wenn wegen der Schwangerschaft oder eines Beschäftigungsverbots bis vier Monate
    nach der Geburt gekündigt wurde und kein anderes Motiv wahrscheinlicher ist. Die Kündigung ist nicht von selbst unwirksam. Die Frist sind zwei Wochen ab Ausspruch. -/
def anfechtbarFrei (lage : Lage) (wegenSchwangerschaft anderesMotivWahrscheinlicher : Grundlagen.Wertung.Wertung) : Grundlagen.Wertung.Wertung :=
  let zeit := match lage with | .schwanger => true | .nachEntbindung m => decide (m < 4) | _ => false
  if zeit then wegenSchwangerschaft.und anderesMotivWahrscheinlicher.nicht else .nein

/-- Befund: Ohne den Grund Schwangerschaft gibt es keine Anfechtung nach Abs 8, mit ihm schon. -/
theorem freie_beispiele :
    anfechtbarFrei .schwanger .ja .nein = .ja ∧ anfechtbarFrei .schwanger .nein .nein = .nein ∧ anfechtbarFrei (.nachEntbindung 4) .ja .nein = .nein ∧
    anfechtbarFrei .schwanger .ja .ja = .nein ∧ anfechtbarFrei (.nachEntbindung 3) .ja .nein = .ja ∧ anfechtbarFrei (.nachFehlgeburt 0) .ja .nein = .nein ∧
    anfechtbarFrei .sonst .ja .nein = .nein ∧ anfechtbarFrei .schwanger .offen .nein = .offen := by
  decide

/-- Befund: Nach der Probezeit ist die Lösung wie eine Kündigung zu behandeln. -/
theorem aufloesung_nach_probezeit (l : Lage) (k n z : Bool) : aufloesung false l k n z = kuendigung l k n z := rfl

/-- § 10 Abs 3 Satz 3 MSchG: Darf das Gericht der Kündigung zustimmen? Nur wenn der Dienstgeber das
    Dienstverhältnis wegen Einschränkung oder Stilllegung (des Betriebs oder einer Abteilung) nicht
    ohne Schaden für den Betrieb aufrechterhalten kann, oder wenn sich die Dienstnehmerin in der
    Tagsatzung nach Rechtsbelehrung mit der Kündigung einverstanden erklärt. -/
def gerichtlicheZustimmungErteilbar (betriebEingeschraenktOderStillgelegt ohneSchadenFortfuehrbar
    dienstnehmerinEinverstanden : Bool) : Bool :=
  (betriebEingeschraenktOderStillgelegt && !ohneSchadenFortfuehrbar) || dienstnehmerinEinverstanden

example :
    gerichtlicheZustimmungErteilbar true false false = true ∧
    gerichtlicheZustimmungErteilbar true true false = false ∧
    gerichtlicheZustimmungErteilbar false false true = true ∧
    gerichtlicheZustimmungErteilbar false false false = false := by
  decide

/-! ## Karenz (§§ 15, 15a) -/

/-- Bis zu welchem Lebensmonat des Kindes reicht der Karenzanspruch der Mutter (§ 15 Abs 1 und 1a,
    § 15a Abs 1)? 22; 24 bei Alleinerziehenden oder wenn die Karenz mit dem Vater geteilt wird. -/
def karenzEndeLebensmonat (alleinerziehend geteilt : Bool) : Nat :=
  if alleinerziehend || geteilt then 24 else 22

/-- Befund: Die Teilung der Karenz verlängert den Anspruch von 22 auf 24 Lebensmonate. -/
theorem karenz_geteilt_laenger :
    karenzEndeLebensmonat false false = 22 ∧ karenzEndeLebensmonat false true = 24 ∧
    karenzEndeLebensmonat true false = 24 := by
  decide

/-- § 15 Abs 3a MSchG und § 2 Abs 5a VKG: Hat der andere Elternteil keinen Anspruch (`andererOhneAnspruch`) und wird der
    Antritt frühestens zwei Monate nach Ende der Schutzfrist gemeldet (`meldungNachZweiMonaten`), reicht die Karenz bis zum
    24. Lebensmonat; sonst gilt `karenzEndeLebensmonat`. -/
def karenzEndeMitAbs3a (andererOhneAnspruch meldungNachZweiMonaten alleinerziehend geteilt : Bool) : Nat :=
  if andererOhneAnspruch && meldungNachZweiMonaten then 24 else karenzEndeLebensmonat alleinerziehend geteilt

/-- 24 Lebensmonate genau bei Teilung, Alleinerziehen oder fehlendem Anspruch mit später Meldung, sonst 22. -/
theorem karenz_ohne_anderen_anspruch (o m a g : Bool) :
    karenzEndeMitAbs3a o m a g = if (o && m) || a || g then 24 else 22 := by
  cases o <;> cases m <;> cases a <;> cases g <;> decide

/-! ## Elternteilzeit (§§ 15h, 15j) -/

/-- Voraussetzungen der Elternteilzeit nach § 15h Abs 1 und § 15j Abs 1. Stunden pro Woche,
    Monate des Dienstverhältnisses, Betriebsgröße und Alter des Kindes in vollen Jahren. -/
structure Teilzeit where
  /-- Monate, die das Dienstverhältnis ununterbrochen gedauert hat (Z 1: 36 Monate). -/
  dienstverhaeltnisMonate : Nat
  /-- Zahl der Dienstnehmer und Dienstnehmerinnen im Betrieb (Z 2: mehr als 20). -/
  dienstnehmerImBetrieb : Nat
  /-- Bisherige wöchentliche Normalarbeitszeit in Stunden. -/
  stundenAlt : Nat
  /-- Künftige wöchentliche Normalarbeitszeit in Stunden (Z 3). -/
  stundenNeu : Nat
  /-- Vollendete Lebensjahre des Kindes (Anspruch bis Ablauf des achten Lebensjahres). -/
  kindAlter : Nat
  /-- Lehrverhältnis (kein Anspruch). -/
  lehrling : Bool := false
  /-- § 15j Abs 1: gemeinsamer Haushalt oder Obsorge nach §§ 177 Abs 4, 179 ABGB. -/
  haushaltOderObsorge : Bool := true
  /-- § 15j Abs 1: der andere Elternteil befindet sich während der Teilzeit (gleichzeitig) in Karenz. -/
  vaterInKarenz : Bool := false
  deriving DecidableEq, Repr

/-- Ergebnis zur Elternteilzeit. -/
inductive Anspruch where
  /-- Rechtsanspruch nach § 15h Abs 1. -/
  | rechtsanspruch
  /-- Kein Rechtsanspruch nach § 15h (Dienstverhältnis, Betriebsgröße, Lehrverhältnis oder Bandbreite);
      eine Vereinbarung bleibt möglich (§ 15i, außerhalb der Bandbreite § 15j Abs 10). -/
  | nurVereinbarung
  /-- Weder Rechtsanspruch nach § 15h noch Vereinbarung nach § 15i: Eine Voraussetzung fehlt, die beide
      verlangen (§ 15j Abs 1: gemeinsamer Haushalt oder Obsorge, Vater nicht gleichzeitig in Karenz;
      Alter des Kindes). -/
  | ausgeschlossen
  deriving DecidableEq, Repr

/-- Voraussetzungen, die § 15h und § 15i gemeinsam verlangen: § 15j Abs 1 (gemeinsamer Haushalt oder
    Obsorge, Vater nicht gleichzeitig in Karenz), Alter des Kindes (bis Ablauf des achten Lebensjahres:
    `kindAlter < 8`). -/
def gemeinsameVoraussetzungen (t : Teilzeit) : Bool :=
  t.haushaltOderObsorge && !t.vaterInKarenz && decide (t.kindAlter < 8)

/-- § 15h Abs 1 Z 3: Bandbreite (Reduktion um mindestens 20 vH, mindestens zwölf Stunden). -/
def bandbreiteEingehalten (t : Teilzeit) : Bool :=
  decide (t.stundenNeu * 100 ≤ t.stundenAlt * 80) && decide (12 ≤ t.stundenNeu)

/-- Eine echte Verringerung: künftig mehr als null und weniger als bisher. -/
def echteVerringerung (t : Teilzeit) : Bool := decide (0 < t.stundenNeu) && decide (t.stundenNeu < t.stundenAlt)

/-- § 15i und § 15j Abs 1: die Voraussetzungen einer Teilzeit, die nach § 15i eingeklagt werden kann: gemeinsame
    Voraussetzungen und Bandbreite (§ 15i: „mindestens 20 vH“ weniger, nicht unter zwölf Stunden). -/
def voraussetzungenVereinbart (t : Teilzeit) : Bool := gemeinsameVoraussetzungen t && bandbreiteEingehalten t

/-- § 15h Abs 1 Z 1 bis 3, § 15i und § 15j Abs 1 und 10 MSchG. Die Reduktion um mindestens 20 vH heißt
    `stundenNeu * 100 ≤ stundenAlt * 80`, die Untergrenze `12 ≤ stundenNeu`. Fehlt eine gemeinsame
    Voraussetzung (`gemeinsameVoraussetzungen`) oder arbeitet sie danach nicht weniger (`echteVerringerung`), ist die
    Teilzeit ausgeschlossen; sonst Rechtsanspruch,
    wenn auch die besonderen Voraussetzungen des § 15h vorliegen (drei Jahre, mehr als 20 Dienstnehmer,
    kein Lehrverhältnis, Bandbreite), sonst nur Vereinbarung. -/
def teilzeit (t : Teilzeit) : Anspruch :=
  if !gemeinsameVoraussetzungen t || !echteVerringerung t then .ausgeschlossen
  else if 36 ≤ t.dienstverhaeltnisMonate && 20 < t.dienstnehmerImBetrieb && !t.lehrling && bandbreiteEingehalten t
  then .rechtsanspruch else .nurVereinbarung

/-- Befund (§ 15h Abs 1 Z 1): Ohne drei Jahre ununterbrochenes Dienstverhältnis gibt es keinen
    Rechtsanspruch. -/
theorem teilzeit_ohne_drei_jahre_kein_anspruch (t : Teilzeit) (h : t.dienstverhaeltnisMonate < 36) :
    teilzeit t ≠ .rechtsanspruch := by
  have : ¬ 36 ≤ t.dienstverhaeltnisMonate := by omega
  unfold teilzeit
  split <;> simp [this]

/-- Befund (§ 15h Abs 1 Z 2): Ohne mehr als 20 Dienstnehmer im Betrieb gibt es keinen Rechtsanspruch. -/
theorem teilzeit_ohne_20_dn_kein_anspruch (t : Teilzeit) (h : t.dienstnehmerImBetrieb ≤ 20) :
    teilzeit t ≠ .rechtsanspruch := by
  have : ¬ 20 < t.dienstnehmerImBetrieb := by omega
  unfold teilzeit
  split <;> simp [this]

/-- Befund (§ 15h Abs 1 Z 3, § 15j Abs 10): Wird die Bandbreite nicht eingehalten (Reduktion um weniger als
    20 vH oder unter zwölf Stunden), gibt es keinen Rechtsanspruch. -/
theorem teilzeit_ohne_bandbreite_kein_anspruch (t : Teilzeit)
    (h : ¬ (t.stundenNeu * 100 ≤ t.stundenAlt * 80 ∧ 12 ≤ t.stundenNeu)) :
    teilzeit t ≠ .rechtsanspruch := by
  have hb : bandbreiteEingehalten t = false := by
    unfold bandbreiteEingehalten
    by_cases h1 : t.stundenNeu * 100 ≤ t.stundenAlt * 80
    · have h2 : ¬ 12 ≤ t.stundenNeu := fun h2 => h ⟨h1, h2⟩
      simp [h2]
    · simp [h1]
  unfold teilzeit
  split <;> simp [hb]

/-- Befund (§ 15j Abs 1 für §§ 15h und 15i): Ohne gemeinsamen Haushalt oder Obsorge, oder wenn sich der
    Vater gleichzeitig in Karenz befindet, ist die Teilzeit ausgeschlossen (nicht nur der
    Rechtsanspruch). -/
theorem teilzeit_ohne_haushalt_ausgeschlossen (t : Teilzeit)
    (h : t.haushaltOderObsorge = false ∨ t.vaterInKarenz = true) : teilzeit t = .ausgeschlossen := by
  unfold teilzeit gemeinsameVoraussetzungen
  rcases h with h | h <;> simp [h]

/-- Befund: Sind die gemeinsamen Voraussetzungen erfüllt, aber fehlen drei Jahre Dienstverhältnis, bleibt
    die Vereinbarung nach § 15i. -/
theorem teilzeit_ohne_drei_jahre_nur_vereinbarung (t : Teilzeit) (h : t.dienstverhaeltnisMonate < 36)
    (hg : gemeinsameVoraussetzungen t = true) (hv : echteVerringerung t = true) : teilzeit t = .nurVereinbarung := by
  have : ¬ 36 ≤ t.dienstverhaeltnisMonate := by omega
  unfold teilzeit
  simp [hg, hv, this]

/-- § 15h Abs 1 Satz 1 bis 3: Höchstdauer der Teilzeit in Monaten: sieben Jahre (84 Monate) abzüglich
    Beschäftigungsverbot nach der Entbindung und der von beiden Elternteilen genommenen Karenz, zuzüglich
    der Zeit zwischen siebtem Geburtstag und Schuleintritt. -/
def hoechstdauerMonate (verbotMonate karenzBeiderMonate zusatzSchuleintritt : Nat) : Nat :=
  84 - (verbotMonate + karenzBeiderMonate) + zusatzSchuleintritt

/-- Befund: Mehr Karenz verkürzt die mögliche Teilzeit nie nach oben. -/
theorem mehr_karenz_nie_mehr_teilzeit (v k1 k2 z : Nat) (h : k1 ≤ k2) :
    hoechstdauerMonate v k2 z ≤ hoechstdauerMonate v k1 z := by
  unfold hoechstdauerMonate; omega

/-- Beispiele: 30 Wochenstunden auf 24 (genau 20 vH weniger) sind zulässig, 30 auf 25 nicht; 12 Stunden
    sind die Untergrenze. Fehlende drei Jahre, Betriebsgröße oder ein Lehrverhältnis: nur Vereinbarung;
    Bandbreite verfehlt: nur Vereinbarung; zu altes Kind, Vater in Karenz, kein Haushalt: ausgeschlossen. -/
example :
    teilzeit ⟨40, 50, 40, 32, 2, false, true, false⟩ = .rechtsanspruch ∧
    teilzeit ⟨40, 50, 30, 25, 2, false, true, false⟩ = .nurVereinbarung ∧
    teilzeit ⟨40, 50, 20, 10, 2, false, true, false⟩ = .nurVereinbarung ∧
    teilzeit ⟨20, 50, 40, 32, 2, false, true, false⟩ = .nurVereinbarung ∧
    teilzeit ⟨40, 20, 40, 32, 2, false, true, false⟩ = .nurVereinbarung ∧
    teilzeit ⟨40, 50, 40, 32, 8, false, true, false⟩ = .ausgeschlossen ∧
    teilzeit ⟨40, 50, 40, 32, 2, true, true, false⟩ = .nurVereinbarung ∧
    teilzeit ⟨40, 50, 40, 32, 2, false, true, true⟩ = .ausgeschlossen ∧
    teilzeit ⟨40, 50, 40, 32, 2, false, false, false⟩ = .ausgeschlossen ∧
    teilzeit ⟨40, 50, 40, 40, 2, false, true, false⟩ = .ausgeschlossen ∧
    teilzeit ⟨40, 50, 40, 50, 2, false, true, false⟩ = .ausgeschlossen ∧
    teilzeit ⟨40, 50, 40, 0, 2, false, true, false⟩ = .ausgeschlossen ∧
    teilzeit ⟨40, 50, 40, 39, 2, false, true, false⟩ = .nurVereinbarung ∧
    teilzeit ⟨40, 50, 40, 1, 2, false, true, false⟩ = .nurVereinbarung ∧
    voraussetzungenVereinbart ⟨40, 50, 40, 32, 2, false, true, false⟩ = true ∧
    voraussetzungenVereinbart ⟨40, 50, 40, 39, 2, false, true, false⟩ = false ∧
    voraussetzungenVereinbart ⟨40, 50, 40, 32, 8, false, true, false⟩ = false ∧
    hoechstdauerMonate 2 22 0 = 60 ∧ hoechstdauerMonate 2 22 6 = 66 := by
  decide

/-! ## Fristen, die von einem Tag zurückgezählt werden -/

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Regel Fristfunktion argKalender)

/-- ‚Spätestens `monate` Monate vor dem Ende‘, gezählt vom letzten Tag oder vom Tag danach zurück: früher und später
    Stichtag (`Grundlagen.DatumZurueck.monateZurueck`). Endet die Karenz am 31. 12., ist es der 30. 9. oder der 1. 10. -/
def vorEndeStichtage (monate : Nat) (letzterTag : Datum) : Datum × Datum :=
  (AustrianLawLean.Grundlagen.DatumZurueck.monateZurueck letzterTag monate,
   AustrianLawLean.Grundlagen.DatumZurueck.monateZurueck (Datum.folgetag letzterTag) monate)

/-- Ist die Erklärung am Tag `erklaerung` spätestens `monate` Monate vor dem Ende? Bis zum früheren Stichtag (samt
    Werktag davor bei einem freien Tag) ja, nach dem späteren nein, dazwischen offen. -/
def vorEndeRechtzeitig (monate : Nat) (letzterTag erklaerung : Datum) : Wertung :=
  let stich := vorEndeStichtage monate letzterTag
  let frueh := (Fristfunktion.rueckwaerts.ende (argKalender .offen) stich.1.toTag).frueh
  let spaet := (Fristfunktion.rueckwaerts.ende (argKalender .offen) stich.2.toTag).spaet
  if spaet < erklaerung.toTag then .nein else if frueh < erklaerung.toTag then .offen else .ja

/-! ## Elternteilzeit ankündigen (§ 15j Abs 3 und 4) -/

/-- § 15j Abs 3 Satz 2 und Abs 4: Ist die schriftliche Bekanntgabe am Tag `meldung` rechtzeitig für einen Beginn am Tag
    `beginn`, wenn die Schutzfrist am Tag `schutzfristEnde` endet? Liegen weniger als drei Monate dazwischen: bis zum Ende
    der Schutzfrist; sonst drei Monate vor dem Beginn. Genau an der Grenze gelten beide Regeln, ihr Unterschied bleibt
    offen. `none`: Beginn noch in der Schutzfrist (§ 15j Abs 3 Satz 1: frühestens danach). -/
def teilzeitAnkuendigung (regel : Regel) (schutzfristEnde beginn meldung : Datum) : Option Wertung :=
  if Datum.le beginn schutzfristEnde then none
  else
    let kurz : Wertung :=
      if Datum.le meldung schutzfristEnde then .ja
      else match (regel.ende (argKalender .offen) schutzfristEnde.toTag).rechtzeitig meldung.toTag with
        | .nein => .nein
        | _ => .offen
    let lang := vorEndeRechtzeitig 3 (Datum.vortag beginn) meldung
    some
      (if Datum.lt beginn (schutzfristEnde.plusMonate 3) then kurz
       else if Datum.lt (schutzfristEnde.folgetag.plusMonate 3) beginn then lang
       else if kurz = lang then kurz else .offen)

/-- Schutzfrist bis 26. 4. 2026. Beginn am 1. 6.: nur bis zum Ende der Schutzfrist (26. 4., ein Sonntag, daher am
    27. 4. offen). Beginn am 1. 10.: drei Monate davor, also bis 30. 6. sicher, am 1. 7. offen, ab 2. 7. zu spät. -/
theorem mschg_teilzeit_ankuendigung :
    teilzeitAnkuendigung .zivilrecht ⟨2026, 4, 26⟩ ⟨2026, 6, 1⟩ ⟨2026, 4, 26⟩ = some .ja ∧
    teilzeitAnkuendigung .zivilrecht ⟨2026, 4, 26⟩ ⟨2026, 6, 1⟩ ⟨2026, 4, 27⟩ = some .offen ∧
    teilzeitAnkuendigung .zivilrecht ⟨2026, 4, 26⟩ ⟨2026, 6, 1⟩ ⟨2026, 4, 28⟩ = some .nein ∧
    teilzeitAnkuendigung .zivilrecht ⟨2026, 4, 26⟩ ⟨2026, 10, 1⟩ ⟨2026, 6, 30⟩ = some .ja ∧
    teilzeitAnkuendigung .zivilrecht ⟨2026, 4, 26⟩ ⟨2026, 10, 1⟩ ⟨2026, 7, 1⟩ = some .offen ∧
    teilzeitAnkuendigung .zivilrecht ⟨2026, 4, 26⟩ ⟨2026, 10, 1⟩ ⟨2026, 7, 2⟩ = some .nein ∧
    teilzeitAnkuendigung .zivilrecht ⟨2026, 4, 26⟩ ⟨2026, 4, 26⟩ ⟨2026, 4, 1⟩ = none ∧
    teilzeitAnkuendigung .zivilrecht ⟨2026, 4, 26⟩ ⟨2026, 7, 1⟩ ⟨2026, 4, 26⟩ = some .ja ∧
    teilzeitAnkuendigung .zivilrecht ⟨2026, 4, 26⟩ ⟨2026, 7, 26⟩ ⟨2026, 4, 26⟩ = some .offen ∧
    teilzeitAnkuendigung .zivilrecht ⟨2026, 4, 26⟩ ⟨2026, 8, 1⟩ ⟨2026, 4, 29⟩ = some .ja ∧
    vorEndeStichtage 3 ⟨2026, 12, 31⟩ = (⟨2026, 9, 30⟩, ⟨2026, 10, 1⟩) := by
  decide +kernel

end AustrianLawLean.MSchG.Mutterschutz
