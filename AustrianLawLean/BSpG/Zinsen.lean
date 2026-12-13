import AustrianLawLean.Grundlagen.Wertung

/-!
# Bausparkassengesetz: Zinsänderungsklausel und Werbung mit dem Zinssatz (§ 7 Abs 3, § 4 Abs 2 und 3 BSpG)

Fassung: RIS, geltende Fassung am 13. Dezember 2026 (Bausparkassengesetz, BGBl. Nr. 532/1993). § 7 BSpG
(`NOR40020804`, in Kraft seit 1. April 2002), § 4 BSpG (`NOR40239137`, in Kraft seit 11. Dezember 2021).

Zitate:
* **§ 7 Abs 3 BSpG:** „Eine Vertragsbestimmung in einem Bausparvertrag, nach der die Bausparkasse den bei der
  Vertragsschließung bestimmten Einlagenzinssatz ändern kann, ist für einen Verbraucher (§ 1 Abs. 1 Z 2 KSchG,
  BGBl. Nr. 140/1979) nicht verbindlich, es sei denn, dass 1. dieses Recht an eine entsprechende Änderung eines im
  Vertrag angeführten Maßstabes gebunden wird, der sachlich gerechtfertigt ist und dessen Änderungen vom Willen der
  Bausparkasse unabhängig sind, und 2. bei einer entsprechenden Änderung des Maßstabes gemäß Z 1 nicht nur eine
  Herabsetzung, sondern auch eine Erhöhung des Einlagenzinssatzes verpflichtend vorgesehen ist. § 6 Abs. 2 Z 3 KSchG
  ist nicht anzuwenden.“
* **§ 4 Abs 2 BSpG:** „Die Bausparkasse hat auf Verlangen dem Interessenten am Abschluß eines Bausparvertrages ihre
  aktuellen Tarifangebote in übersichtlicher Form und die Allgemeinen Bedingungen für das Bauspargeschäft
  auszuhändigen. Die aktuellen Tarifangebote haben auch die jeweils gültige Effektivverzinsung für Bauspareinlagen,
  allenfalls angegeben an Hand eines repräsentativen Beispiels, zu enthalten. In die Berechnung der
  Effektivverzinsung sind Entgelte, die allenfalls für Dienstleistungen im Zusammenhang mit Bauspareinlagen
  verlangt werden, einzubeziehen.“
* **§ 4 Abs 3 BSpG:** „Jede Werbung über die Bereitschaft zum Abschluß eines Bausparvertrages hat - sofern sie
  Zahlenangaben über den Zinssatz für Bauspareinlagen enthält - die jeweils gültige Effektivverzinsung gemäß Abs. 2,
  allenfalls an Hand eines repräsentativen Beispiels, anzugeben.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "BSpG"`, `"BSpG §7"` und `"Bausparkassengesetz"`, Gericht `Justiz`: kein Rechtssatz zu § 7
oder § 4 BSpG (der einzige Treffer, RS0119033, betrifft § 1 Abs 2, siehe `BSpG.Begriffe`). Der Gedanke, dass eine
Zinsanpassungsklausel in beide Richtungen wirken muss, ist aus der Verbraucherrechtsprechung zu § 6 Abs 1 Z 5 KSchG
bekannt; diese wurde hier nicht abgefragt und nicht übernommen.

## Befunde

* **Eine nur nach unten wirkende Zinsklausel genügt nie** (`ohne_erhoehung_nein`, Beispiel mit nur verpflichtender Herabsetzung): Ist die
  Erhöhung des Einlagenzinssatzes bei steigendem Maßstab nicht verpflichtend vorgesehen, ist § 7 Abs 3 Z 2 feststehend
  nicht erfüllt, gleichgültig wie die Wertungen zum Maßstab ausfallen.
* **Alle vier Voraussetzungen sind nötig und genügen** (`abs3_ja_gdw`): Die Klausel besteht die Prüfung nach § 7 Abs 3
  genau dann, wenn der Maßstab im Vertrag angeführt ist, sachlich gerechtfertigt und vom Willen der Bausparkasse
  unabhängig ist und Erhöhung und Herabsetzung verpflichtend vorgesehen sind (unter der Lesart, dass auch die
  Herabsetzung verpflichtend vorgesehen sein muss).
* **Offen, wo die Wertung offen ist** (`abs3_offen_wenn`): Sind alle Tatsachen günstig, keine Wertung verneint und eine
  nicht entschieden, bleibt das Ergebnis offen; es wird nie als „verbindlich“ gelesen. Verneint eine Wertung, ist das
  Ergebnis `nein`, auch wenn die andere offen ist (`abs3_nein_bei_verneinung`).
* **Monotonie** (`abs3_monoton`, `abs3_monoton_unabhaengig`): Entscheidet man eine der beiden Wertungen, verfeinert sich das
  Ergebnis.
* **Werbung** (`werbung_ok_ohne_zahl`, `werbung_ok_mit_effektiv`, `werbung_verstoss`): Wer mit einem Zinssatz wirbt, muss die
  Effektivverzinsung nennen; Werbung ohne Zinszahl löst die Pflicht nicht aus.

## Nicht modelliert

* Die Wirkung für Unternehmer: § 7 Abs 3 BSpG nennt nur Verbraucher. Das Modell trifft für Unternehmer keine Aussage
  (`abs3` ist nur für Verbraucherverträge gemeint; „nicht geregelt“ heißt nicht „zulässig“).
* Alle anderen Gründe der Unwirksamkeit (§ 879 ABGB, § 6 KSchG im Übrigen, Transparenzgebot § 6 Abs 3 KSchG). § 7 Abs 3
  letzter Satz schließt § 6 Abs 2 Z 3 KSchG aus; das Modell wertet das nicht aus.
* Wer Verbraucher ist (§ 1 Abs 1 Z 2 KSchG) und was ein „sachlich gerechtfertigter“ Maßstab ist: beides ist Eingabe
  (`sachlichGerechtfertigt` ist eine `Wertung`; der Verbraucherbegriff steht vor der Prüfung).
* Die Berechnung der Effektivverzinsung und die Form des „repräsentativen Beispiels“; Rechtsfolge eines Verstoßes gegen
  § 4 Abs 2 und 3 (Sanktion, Wettbewerbsrecht).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.BSpG.Zinsen

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Eine Zinsänderungsklausel in einem Bausparvertrag mit einem Verbraucher (§ 7 Abs 3 BSpG). Die Tatsachen sind Pflichtfelder;
    die zwei Wertungen haben die Voreinstellung `offen`. -/
structure Klausel where
  /-- Z 1: Das Änderungsrecht ist an die Änderung eines im Vertrag angeführten Maßstabes gebunden. -/
  massstabImVertrag : Bool
  /-- Z 1: Der Maßstab ist sachlich gerechtfertigt (unbestimmter Rechtsbegriff). -/
  sachlichGerechtfertigt : Wertung := .offen
  /-- Z 1: Änderungen des Maßstabes sind vom Willen der Bausparkasse unabhängig (Wertung, etwa bei einem
      Maßstab, den die Bausparkasse mitbestimmt). -/
  unabhaengigVomWillen : Wertung := .offen
  /-- Z 2: Bei entsprechender Änderung des Maßstabes ist eine Erhöhung des Einlagenzinssatzes verpflichtend vorgesehen. -/
  erhoehungVerpflichtend : Bool
  /-- Z 2 (Lesart, siehe `abs3`): Auch die Herabsetzung ist verpflichtend vorgesehen, nicht nur möglich. -/
  herabsetzungVerpflichtend : Bool

/-- **§ 7 Abs 3 BSpG (nur Verbraucherverträge):** Ergebnis der Prüfung der Ausnahme „es sei denn …“. `ja`: die Klausel
    erfüllt die Voraussetzungen Z 1 und Z 2 und ist insoweit nicht nach Abs 3 unverbindlich; `nein`: sie ist nach Abs 3
    für den Verbraucher nicht verbindlich; `offen`: eine Wertung ist nicht entschieden.

    **Lesart:** Z 2 „nicht nur eine Herabsetzung, sondern auch eine Erhöhung … verpflichtend vorgesehen ist“ wird so
    gelesen, dass die Herabsetzung ebenso verpflichtend sein muss wie die Erhöhung. Der Wortlaut sagt es nicht ausdrücklich;
    die Alternative (nur Erhöhung verpflichtend) hätte `herabsetzungVerpflichtend` aus der Konjunktion zu streichen. -/
def abs3 (k : Klausel) : Wertung :=
  Wertung.und (Wertung.ofBool k.massstabImVertrag)
    (Wertung.und k.sachlichGerechtfertigt
      (Wertung.und k.unabhaengigVomWillen
        (Wertung.ofBool (k.erhoehungVerpflichtend && k.herabsetzungVerpflichtend))))

/-- **Monotonie in der zweiten Wertung:** Entscheidet man `unabhaengigVomWillen`, verfeinert sich das Ergebnis. -/
theorem abs3_monoton_unabhaengig (m : Bool) (s u u' : Wertung) (e h : Bool) (hu : Wertung.Verfeinert u u') :
    Wertung.Verfeinert (abs3 ⟨m, s, u, e, h⟩) (abs3 ⟨m, s, u', e, h⟩) := by
  unfold Wertung.Verfeinert at hu
  cases s <;> cases u <;> cases u' <;> cases m <;> cases e <;> cases h <;>
    simp_all [abs3, Wertung.und, Wertung.ofBool, Wertung.Verfeinert]

/-- Kurzform für Beispiele: Maßstab im Vertrag, sachlich gerechtfertigt, vom Willen unabhängig, Erhöhung und Herabsetzung
    verpflichtend. -/
def muster (m : Bool) (s u : Wertung) (e h : Bool) : Klausel := ⟨m, s, u, e, h⟩

/-- **Feststehend schlägt offen:** Ist die Erhöhung nicht verpflichtend vorgesehen (Z 2), ist die Klausel nach Abs 3
    unverbindlich, gleichgültig wie die Wertungen zu Z 1 ausfallen. -/
theorem ohne_erhoehung_nein (k : Klausel) (h : k.erhoehungVerpflichtend = false) : abs3 k = .nein := by
  cases hm : k.massstabImVertrag <;> cases hs : k.sachlichGerechtfertigt <;> cases hu : k.unabhaengigVomWillen <;>
    simp [abs3, h, hm, hs, hu, Wertung.und, Wertung.ofBool]

/-- Fehlt der Maßstab im Vertrag (Z 1), ist die Klausel ebenfalls feststehend nicht verbindlich. -/
theorem ohne_massstab_nein (k : Klausel) (h : k.massstabImVertrag = false) : abs3 k = .nein := by
  cases hs : k.sachlichGerechtfertigt <;> cases hu : k.unabhaengigVomWillen <;> cases k.erhoehungVerpflichtend <;>
    cases k.herabsetzungVerpflichtend <;> simp [abs3, h, hs, hu, Wertung.und, Wertung.ofBool]

/-- **Satz:** Die Voraussetzungen von § 7 Abs 3 sind erfüllt (`ja`) genau dann, wenn alle vier Voraussetzungen erfüllt sind. -/
theorem abs3_ja_gdw (k : Klausel) :
    abs3 k = .ja ↔ (k.massstabImVertrag = true ∧ k.sachlichGerechtfertigt = .ja ∧ k.unabhaengigVomWillen = .ja ∧
      k.erhoehungVerpflichtend = true ∧ k.herabsetzungVerpflichtend = true) := by
  obtain ⟨a, b, c, d, e⟩ := k
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> simp [abs3, Wertung.und, Wertung.ofBool]

/-- Sind alle Tatsachen günstig, verneint keine Wertung und ist mindestens eine nicht entschieden, bleibt das Ergebnis offen und
    wird nie wie „verbindlich“ gelesen. -/
theorem abs3_offen_wenn (s u : Wertung) (hs : s ≠ .nein) (hu : u ≠ .nein) (ho : s = .offen ∨ u = .offen) :
    abs3 (muster true s u true true) = .offen := by
  cases s <;> cases u <;> simp_all [abs3, muster, Wertung.und, Wertung.ofBool]

/-- Beispiel zu `abs3_offen_wenn`: Der Maßstab ist sachlich gerechtfertigt, seine Unabhängigkeit ist offen. -/
example : abs3 (muster true .ja .offen true true) = .offen := by decide

/-- Verneint eine Wertung, ist das Ergebnis `nein`, auch wenn die andere offen ist (feststehend schlägt offen). -/
theorem abs3_nein_bei_verneinung (s u : Wertung) (h : s = .nein ∨ u = .nein) :
    abs3 (muster true s u true true) = .nein := by
  cases s <;> cases u <;> simp_all [abs3, muster, Wertung.und, Wertung.ofBool]

/-- Beispiel zu `abs3_nein_bei_verneinung`: Der Maßstab ist nicht sachlich gerechtfertigt, seine Unabhängigkeit ist offen. -/
example : abs3 (muster true .nein .offen true true) = .nein := by decide

/-- **Monotonie in der ersten Wertung:** Entscheidet man `sachlichGerechtfertigt`, verfeinert sich das Ergebnis. -/
theorem abs3_monoton (m : Bool) (s s' u : Wertung) (e h : Bool) (hs : Wertung.Verfeinert s s') :
    Wertung.Verfeinert (abs3 ⟨m, s, u, e, h⟩) (abs3 ⟨m, s', u, e, h⟩) := by
  unfold Wertung.Verfeinert at hs
  cases s <;> cases s' <;> cases m <;> cases u <;> cases e <;> cases h <;>
    simp_all [abs3, Wertung.und, Wertung.ofBool, Wertung.Verfeinert]

/-- Nicht-Leerheit, Ausgang `ja`: Eine Klausel mit vertraglichem Maßstab, der sachlich gerechtfertigt und vom Willen der
    Bausparkasse unabhängig ist, und mit Erhöhung und Herabsetzung. -/
example : abs3 (muster true .ja .ja true true) = .ja := by decide

/-- Nicht-Leerheit, Ausgang `nein`: Nur Herabsetzung. -/
example : abs3 (muster true .ja .ja false true) = .nein := by decide

/-- Nicht-Leerheit, Ausgang `nein` bei einer Wertung: Der Maßstab ist von der Bausparkasse abhängig. -/
example : abs3 (muster true .ja .nein true true) = .nein := by decide

/-- Eine Klausel, die gar nichts angibt (alle Wertungen unentschieden, keine Tatsache günstig), ist `nein`, nicht `offen`. -/
example : abs3 (muster false .offen .offen false false) = .nein := by decide

/-! ## § 4 Abs 3: Werbung mit dem Zinssatz -/

/-- **§ 4 Abs 3 BSpG:** Hat die Werbung für einen Bausparvertrag Zahlenangaben über den Zinssatz für Bauspareinlagen
    (`nenntZinssatz`), muss sie die Effektivverzinsung angeben (`nenntEffektivverzinsung`). Ohne Zinszahl besteht keine
    Pflicht. `true`: die Pflicht ist erfüllt oder nicht ausgelöst. -/
def werbungErfuelltPflicht (nenntZinssatz nenntEffektivverzinsung : Bool) : Bool :=
  !nenntZinssatz || nenntEffektivverzinsung

/-- Werbung ohne Zahlenangabe zum Zinssatz löst die Pflicht nicht aus. -/
theorem werbung_ok_ohne_zahl (e : Bool) : werbungErfuelltPflicht false e = true := rfl

/-- Mit Zinszahl und Effektivverzinsung ist die Pflicht erfüllt. -/
theorem werbung_ok_mit_effektiv : werbungErfuelltPflicht true true = true := rfl

/-- Mit Zinszahl, aber ohne Effektivverzinsung liegt ein Verstoß gegen § 4 Abs 3 vor. -/
theorem werbung_verstoss : werbungErfuelltPflicht true false = false := rfl

end AustrianLawLean.BSpG.Zinsen
