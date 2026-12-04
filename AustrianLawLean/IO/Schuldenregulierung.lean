/-!
# Schuldenregulierungsverfahren und Zahlungsplan (§§ 181, 182, 193 bis 196, 147 IO)

Fassung: RIS, geltende Fassung am 4. Dezember 2026. IO § 181 (`NOR40193996`), § 182 (`NOR40193997`),
§ 193 (`NOR40194014`), § 194 (`NOR40236981`), § 195 (`NOR40118016`), § 196 (`NOR40118519`),
§ 147 (`NOR40117970`).

Zitate:
* **§ 181 IO:** „Ist der Schuldner eine natürliche Person, so gelten die Bestimmungen des ordentlichen
  Verfahrens mit den in §§ 182 bis 216 festgelegten Besonderheiten.“
* **§ 182 Abs 1 IO:** „Betreibt der Schuldner kein Unternehmen, so ist Insolvenzgericht das zum
  Zeitpunkt der Antragstellung örtlich zuständige Bezirksgericht“ […] „(Schuldenregulierungsverfahren).“
* **§ 193 Abs 1 IO:** „Der Schuldner kann bereits zugleich mit dem Antrag auf Eröffnung des
  Insolvenzverfahrens oder danach bis zur Aufhebung des Insolvenzverfahrens den Abschluss eines
  Zahlungsplans beantragen. Soweit nichts anderes angeordnet ist, gelten hiefür die Bestimmungen über den
  Sanierungsplan.“
* **§ 194 Abs 1 IO:** „Der Schuldner muß den Insolvenzgläubigern mindestens eine Quote anbieten, die
  seiner Einkommenslage in den folgenden drei Jahren entspricht. Die Zahlungsfrist darf sieben Jahre
  nicht übersteigen. Bezieht der Schuldner in diesem Zeitraum voraussichtlich kein pfändbares Einkommen
  oder übersteigt dieses das Existenzminimum nur geringfügig, so braucht er keine Zahlungen
  anzubieten.“
* **§ 194 Abs 2 IO:** „Der Antrag auf Annahme eines Zahlungsplans ist unzulässig, wenn 1. der Schuldner
  flüchtig ist oder 2. der Schuldner trotz Auftrag das Vermögensverzeichnis nicht vorgelegt oder vor dem
  Insolvenzgericht nicht unterfertigt hat oder 3. der Inhalt des Zahlungsplans gegen die §§ 149 bis 151
  oder gegen zwingende Rechtsvorschriften verstößt oder 4. vor weniger als zehn Jahren ein
  Abschöpfungsverfahren eingeleitet wurde.“
* **§ 195 IO:** „Dem Zahlungsplan ist die Bestätigung zu versagen, wenn 1. ein Grund vorliegt, aus dem
  der Antrag auf Annahme des Zahlungsplans unzulässig ist (§ 194 Abs. 2), oder 2. die für das Verfahren
  und die Annahme des Zahlungsplans geltenden Vorschriften nicht beachtet worden sind, es sei denn, daß
  diese Mängel nachträglich behoben werden können oder nach der Sachlage nicht erheblich sind, oder 3.
  wenn der Zahlungsplan durch eine gegen § 150a verstoßende Begünstigung eines Gläubigers zustande
  gebracht worden ist.“
* **§ 196 Abs 1 Satz 1 IO:** „Das Insolvenzverfahren ist mit Eintritt der Rechtskraft der Bestätigung des
  Zahlungsplans aufgehoben.“
* **§ 196 Abs 2 IO:** „Zahlt der Schuldner die Masseforderungen nicht binnen einer vom Gericht
  angemessen festzusetzenden Frist, die drei Jahre nicht übersteigen darf, so ist der Zahlungsplan
  nichtig. Die Nichtigkeit des Zahlungsplans tritt erst dann ein, wenn der Schuldner die Masseforderungen
  trotz Aufforderung unter Einräumung einer mindestens vierwöchigen Nachfrist nicht gezahlt hat. Die
  Aufforderung hat einen Hinweis auf diese Rechtsfolge zu enthalten.“
* **§ 147 Abs 1 Satz 1 IO** (Annahme, anwendbar nach § 193 Abs 1): „Zur Annahme des Sanierungsplans ist
  erforderlich, dass die Mehrheit der bei der Tagsatzung anwesenden stimmberechtigten Insolvenzgläubiger
  dem Antrag zustimmt und dass die Gesamtsumme der Forderungen der zustimmenden Insolvenzgläubiger mehr
  als die Hälfte der Gesamtsumme der Forderungen der bei der Tagsatzung anwesenden stimmberechtigten
  Insolvenzgläubiger beträgt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "IO §199"`, Gericht `Justiz`: keine Treffer unter diesem Normkürzel;
`"IO §194"`, Gericht `Justiz`: zwei Rechtssätze (unten). Für das Zusammenspiel mit dem Unterhalt: OGH
RS0128751 und RS0125930 (siehe `EO/Unterhaltsexekution.lean` und unten).
* **OGH RS0126627** (ECLI:AT:OGH0002:2011:RS0126627, IO § 194, KO § 194), im Wortlaut: „Für die
  Bestätigung eines Zahlungsplans können keine zusätzlichen Unzulässigkeits- oder Versagungsgründe
  wirksam vereinbart werden. Die Unzulässigkeits- und Versagungsgründe sind in den §§ 194 und 195 KO
  taxativ geregelt, sodass die voraussichtliche Nichterfüllbarkeit des Zahlungsplans keinen
  Unzulässigkeitsgrund darstellt.“ Das deckt, dass `zahlungsplan_zulaessig` die Unzulässigkeitsgründe
  abschließend aufzählt (Rechtssatz zur KO, wortgleiche Gründe: Analogie für die IO).
* **OGH RS0130880** (ECLI:AT:OGH0002:2016:RS0130880, IO § 194), im Wortlaut: „Nach Abschluss des
  Vorprüfungsverfahrens besteht keine amtswegige Überprüfungsmöglichkeit mehr, ob Einleitungshindernisse
  vorlagen und ob der vorgelegte Zahlungsplan zulässig ist. Den Gläubigern steht es jedoch zu, ihre
  Einwendungen über die Zulässigkeit des Zahlungsplans in der Prüfungstagsatzung zu erheben und
  substanziiert vorzubringen, dass und warum der angebotene Zahlungsplan gegen gesetzliche Bestimmungen
  verstößt.“ (Verfahrensfrage, nicht modelliert.) Zu den 13. und 14. Gehältern in der Einkommenslage des
  § 194 Abs 1 gibt es keinen Rechtssatz; ihre Einbeziehung in die Mindestquote (Fall 4.2) ist
  **Anwendung**.
* **OGH RS0125930** (ECLI:AT:OGH0002:2010:RS0125930), im Wortlaut: „Der Umstand, dass dem
  Unterhaltspflichtigen sein Erwerbseinkommen aufgrund der Eröffnung des Konkurses über sein Vermögen
  oder daran anschließender insolvenzrechtlicher Konsequenzen (Abschöpfungsverfahren, Zahlungsplan,
  Zwangsausgleich) nicht zur Gänze zur Verfügung steht, führt für sich allein nicht zu einer
  Verminderung seiner Unterhaltspflicht.“

## Befunde

* **Zehn Jahre Sperre, sieben Jahre Frist (`zahlungsplan_zulaessig`):** Ein Zahlungsplan darf höchstens
  sieben Jahre laufen. Ist vor weniger als zehn Jahren ein Abschöpfungsverfahren eingeleitet worden, ist
  der Antrag auf Annahme unzulässig (§ 194 Abs 2 Z 4); die Sperre für ein neues Abschöpfungsverfahren
  beträgt dagegen 20 Jahre (`IO/Abschoepfung.lean`, `abschoepfung_sperre_laenger_als_zahlungsplan_sperre`).
* **Zwei Mehrheiten (`annahme_braucht_beide_mehrheiten`):** Der Zahlungsplan ist nur angenommen, wenn
  die Mehrheit der anwesenden stimmberechtigten Gläubiger nach Köpfen und nach Forderungssummen
  zustimmt (mehr als die Hälfte, nicht die Hälfte).
* **Kein Zahlungsplan, kein Abschöpfungsverfahren ohne Weiteres (`weg_abschoepfung_nur_bei_ablehnung`):** Die Entscheidung über das
  Abschöpfungsverfahren fällt nach § 200 Abs 1 erst, wenn dem zulässigen Zahlungsplan die Bestätigung
  versagt wurde. Ist der Antrag unzulässig, gibt das Modell keine Auskunft über den weiteren Weg
  (`Weg.unzulaessig`).
* **Quote und Einkommenslage (`mindestquote`):** § 194 Abs 1 verlangt eine Quote, „die seiner
  Einkommenslage in den folgenden drei Jahren entspricht“. Das Modell setzt dafür die pfändbaren Beträge
  der drei Jahre (36 Monate) an; das ist eine **Anwendung**, kein Wortlaut des Gesetzes
  (`mindestquote_monoton`).

**Annahmen:** (1) Zeitangaben in Jahren und Tagen ganzzahlig. (2) „Mehr als die Hälfte“ heißt
`2 * zustimmend > anwesend`.

## Nicht modelliert

* Das Insolvenzverfahren selbst (Eröffnung, Insolvenzverwalter, Verwertung des Vermögens, § 193
  Abs 2), die Ausnahme bei fehlendem oder nur geringfügig übersteigendem pfändbaren Einkommen (§ 194 Abs 1 Satz 3, nur als Betrag 0 der Mindestquote),
  die Gleichbehandlung nach §§ 149 bis 151 IO, begünstigte Gläubiger nach § 150a, Absonderungsgläubiger.
* Die zweite Tagsatzung nach § 147 Abs 2, die Bestätigung selbst (§ 195 Z 2, Mängel), Wiederaufleben
  der Forderungen. Die Nichtigkeit nach § 196 Abs 2 ist dagegen modelliert (`nichtig`), ohne die Höhe
  der gerichtlichen Frist (höchstens drei Jahre) zu prüfen.
* Zuständigkeit (§ 182): nur zitiert; ob der Schuldner ein Unternehmen betreibt, entscheidet der
  Aufrufer.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.IO.Schuldenregulierung

/-- Höchste Zahlungsfrist des Zahlungsplans in Jahren (§ 194 Abs 1 Satz 2). -/
def hoechstFristJahre : Nat := 7

/-- Zeitraum, nach dessen Einkommenslage die Quote bemessen wird, in Monaten (§ 194 Abs 1 Satz 1:
    „in den folgenden drei Jahren“). -/
def einkommensMonate : Nat := 36

/-- Sperre für den Zahlungsplan nach einem Abschöpfungsverfahren in Jahren (§ 194 Abs 2 Z 4). -/
def sperreNachAbschoepfungJahre : Nat := 10

/-- Gründe, aus denen der Antrag auf Annahme des Zahlungsplans unzulässig ist (§ 194 Abs 2). -/
structure Antrag where
  /-- Z 1: Der Schuldner ist flüchtig. -/
  fluechtig : Bool := false
  /-- Z 2: Das Vermögensverzeichnis wurde trotz Auftrag nicht vorgelegt oder nicht unterfertigt. -/
  verzeichnisFehlt : Bool := false
  /-- Z 3: Der Inhalt verstößt gegen §§ 149 bis 151 IO oder zwingende Rechtsvorschriften. -/
  verstoestGegenVorschriften : Bool := false
  /-- Z 4: Vor wie vielen Jahren wurde ein Abschöpfungsverfahren eingeleitet (`none`: noch nie). -/
  jahreSeitAbschoepfung : Option Nat := none
  /-- Zahlungsfrist des angebotenen Zahlungsplans in Jahren (§ 194 Abs 1 Satz 2). -/
  fristJahre : Nat
  deriving DecidableEq, Repr

/-- § 194 Abs 2 Z 4: vor weniger als zehn Jahren wurde ein Abschöpfungsverfahren eingeleitet. -/
def abschoepfungInSperre (a : Antrag) : Bool :=
  match a.jahreSeitAbschoepfung with
  | none => false
  | some j => decide (j < sperreNachAbschoepfungJahre)

/-- Der Antrag auf Annahme eines Zahlungsplans ist unzulässig (§ 194 Abs 2 Z 1 bis 4). -/
def unzulaessig (a : Antrag) : Bool :=
  a.fluechtig || a.verzeichnisFehlt || a.verstoestGegenVorschriften || abschoepfungInSperre a

/-- Zahlungsplan formal zulässig: Der Antrag ist nicht unzulässig (§ 194 Abs 2) und die Zahlungsfrist
    übersteigt sieben Jahre nicht (§ 194 Abs 1 Satz 2). -/
def zahlungsplanZulaessig (a : Antrag) : Bool :=
  !unzulaessig a && decide (a.fristJahre ≤ hoechstFristJahre)

/-- Annahme nach § 147 Abs 1 (anwendbar nach § 193 Abs 1): Die Mehrheit der anwesenden
    stimmberechtigten Insolvenzgläubiger stimmt zu (Köpfe) und die Forderungen der Zustimmenden machen
    mehr als die Hälfte der Forderungen der Anwesenden aus (Summen). -/
def angenommen (zustimmendeKoepfe anwesendeKoepfe zustimmendeSumme anwesendeSumme : Nat) : Bool :=
  decide (anwesendeKoepfe < 2 * zustimmendeKoepfe) &&
    decide (anwesendeSumme < 2 * zustimmendeSumme)

/-- Mindestquote als Betrag über die Einkommenslage der folgenden drei Jahre (§ 194 Abs 1 Satz 1):
    36 Monate des pfändbaren Betrags. **Anwendung**, nicht Gesetzeswortlaut. Bezieht der Schuldner kein
    pfändbares Einkommen, ist es 0 (§ 194 Abs 1 Satz 3: er braucht keine Zahlungen anzubieten). -/
def mindestquote (pfaendbarMonatlich : Nat) : Nat := einkommensMonate * pfaendbarMonatlich

/-- Der weitere Weg nach dem Zahlungsplan. -/
inductive Weg where
  /-- Der Antrag ist unzulässig: Bestätigung zu versagen (§ 195 Z 1); über den weiteren Weg sagt das
      Modell nichts (insbesondere nicht, ob ein Abschöpfungsverfahren in Frage kommt). -/
  | unzulaessig
  /-- Der Zahlungsplan ist angenommen: Bestätigung (§ 195 Z 2 und 3 vorbehalten), Aufhebung mit
      Rechtskraft (§ 196 Abs 1). -/
  | zahlungsplanBestaetigen
  /-- Zulässig, aber nicht angenommen: Entscheidung über das Abschöpfungsverfahren
      (§ 200 Abs 1, soweit ein Antrag vorliegt; § 199 Abs 1). -/
  | abschoepfungPruefen
  deriving DecidableEq, Repr

/-- Weg nach der Tagsatzung über den Zahlungsplan: unzulässig; angenommen und zulässig; zulässig,
    aber nicht angenommen. -/
def weg (a : Antrag) (angenommenWurde : Bool) : Weg :=
  if !zahlungsplanZulaessig a then .unzulaessig
  else if angenommenWurde then .zahlungsplanBestaetigen
  else .abschoepfungPruefen

/-- § 196 Abs 2: Der Zahlungsplan ist nichtig, wenn die Masseforderungen nicht gezahlt wurden, die
    vom Gericht gesetzte Frist (höchstens drei Jahre) abgelaufen ist und der Schuldner trotz
    Aufforderung mit Nachfrist von mindestens vier Wochen nicht gezahlt hat; die Aufforderung muss einen
    Hinweis auf die Rechtsfolge (Nichtigkeit) enthalten (Satz 3). -/
def nichtig (masseGezahlt fristAbgelaufen aufgefordert : Bool) (nachfristWochen : Nat)
    (nachfristAbgelaufen hinweisEnthalten : Bool) : Bool :=
  !masseGezahlt && fristAbgelaufen && aufgefordert && decide (4 ≤ nachfristWochen) && nachfristAbgelaufen &&
    hinweisEnthalten

/-- Beispiel für einen zulässigen Antrag: sechs Jahre Zahlungsfrist, kein Hindernis. -/
def antragOk : Antrag := { fristJahre := 6 }

/-- Beispiele: ein glatter Antrag ist zulässig; mehr als sieben Jahre oder ein Abschöpfungsverfahren
    vor neun Jahren machen ihn unzulässig; zehn Jahre danach ist wieder alles frei. -/
example :
    zahlungsplanZulaessig antragOk = true ∧
    zahlungsplanZulaessig { fristJahre := 8 } = false ∧
    zahlungsplanZulaessig { fristJahre := 7 } = true ∧
    zahlungsplanZulaessig { fristJahre := 5, jahreSeitAbschoepfung := some 9 } = false ∧
    zahlungsplanZulaessig { fristJahre := 5, jahreSeitAbschoepfung := some 10 } = true ∧
    zahlungsplanZulaessig { fristJahre := 5, fluechtig := true } = false := by
  decide

/-- Beispiele: Ohne beide Mehrheiten keine Annahme (3 von 5 Köpfen, aber nur 40 von 100 Summe;
    2 von 5 Köpfen und 60 von 100; genau die Hälfte reicht nicht); mit beiden ist angenommen. -/
example :
    angenommen 3 5 60 100 = true ∧
    angenommen 3 5 40 100 = false ∧
    angenommen 2 5 60 100 = false ∧
    angenommen 2 4 60 100 = false ∧
    angenommen 3 4 51 100 = true := by
  decide

/-- Beispiele für den Weg und die Nichtigkeit. -/
example :
    weg antragOk true = .zahlungsplanBestaetigen ∧
    weg antragOk false = .abschoepfungPruefen ∧
    weg { fristJahre := 9 } true = .unzulaessig ∧
    nichtig false true true 4 true true = true ∧
    nichtig false true true 4 true false = false ∧
    nichtig false true true 3 true true = false ∧
    nichtig true true true 4 true true = false ∧
    mindestquote 28500 = 1026000 ∧ mindestquote 0 = 0 := by
  decide

/-- Befund (§ 194 Abs 2 Z 4 mit Abs 1): Der Zahlungsplan ist nur zulässig, wenn nicht vor weniger als
    zehn Jahren ein Abschöpfungsverfahren eingeleitet wurde und die Frist höchstens sieben Jahre
    beträgt. -/
theorem zahlungsplan_zulaessig (a : Antrag) :
    zahlungsplanZulaessig a = true ↔
      (a.fluechtig = false ∧ a.verzeichnisFehlt = false ∧ a.verstoestGegenVorschriften = false ∧
        abschoepfungInSperre a = false ∧ a.fristJahre ≤ 7) := by
  unfold zahlungsplanZulaessig unzulaessig hoechstFristJahre
  cases a.fluechtig <;> cases a.verzeichnisFehlt <;> cases a.verstoestGegenVorschriften <;>
    cases abschoepfungInSperre a <;> simp

/-- Befund (§ 147 Abs 1): Für die Annahme braucht es beide Mehrheiten, nach Köpfen und nach Summen,
    jeweils mehr als die Hälfte der anwesenden stimmberechtigten Gläubiger. -/
theorem annahme_braucht_beide_mehrheiten (k a s t : Nat) :
    angenommen k a s t = true ↔ (a < 2 * k ∧ t < 2 * s) := by
  unfold angenommen
  simp

/-- Befund: Je höher das pfändbare Einkommen, desto höher die verlangte Mindestquote (Anwendung). -/
theorem mindestquote_monoton {p q : Nat} (h : p ≤ q) : mindestquote p ≤ mindestquote q := by
  unfold mindestquote einkommensMonate
  omega

/-- Befund (§ 200 Abs 1): Ein Zahlungsplan, der zulässig ist und abgelehnt wird, führt auf das
    Abschöpfungsverfahren; ein angenommener nie; ein unzulässiger nie darauf (das Modell sagt dann
    nichts weiter). -/
theorem weg_abschoepfung_nur_bei_ablehnung (a : Antrag) (b : Bool) :
    weg a b = .abschoepfungPruefen ↔ (zahlungsplanZulaessig a = true ∧ b = false) := by
  unfold weg
  cases h : zahlungsplanZulaessig a <;> cases b <;> simp

end AustrianLawLean.IO.Schuldenregulierung
