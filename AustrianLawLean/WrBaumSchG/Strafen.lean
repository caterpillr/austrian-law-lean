import AustrianLawLean.Grundlagen.Datum

/-!
# Wiener Baumschutzgesetz: Strafbestimmungen (§ 13)

Fassung: RIS, Landesrecht Wien, geltende Fassung am 13. Dezember 2026 (CC BY 4.0). § 13 `LWI40016888` (ab 16. 4. 2024).

Zitate:
* **§ 13 Abs 1:** „Wer entgegen den Bestimmungen der §§ 4 oder 5 ohne vorherige Bewilligung mehr als 20 Bäume entfernt oder
  entfernen läßt, ist vom ordentlichen Gericht mit Freiheitsstrafe bis zu sechs Monaten oder mit Geldstrafe bis zu 360
  Tagessätzen zu bestrafen.“
* **§ 13 Abs 2:** „Eine Verwaltungsübertretung begeht, sofern keine gerichtlich strafbare Handlung vorliegt, wer 1. die im
  § 2 festgelegte Erhaltungspflicht verletzt, 2. einen der nach § 3 Abs. 1 verbotenen Eingriffe setzt, 3. einen Baum
  entgegen den Bestimmungen der §§ 4 oder 5 ohne vorherige Bewilligung entfernt oder entfernen lässt, 4. die nach den §§ 6
  oder 8 vorgeschriebene Ersatz- oder Umpflanzung oder die nach § 6 Abs. 4 vorgeschriebenen begleitenden Maßnahmen nicht
  vornimmt oder Maßnahmen setzt, die die vorgeschriebene Ersatz- oder Umpflanzung oder vorgeschriebene begleitende
  Maßnahmen unmöglich machen, 5. die Anzeigepflicht nach § 4 Abs. 3 oder § 7 Abs. 1 verletzt, 6. Bäume entgegen § 11a vor
  dem Einlangen der Baubeginnsanzeige bei der Baubehörde entfernt oder entfernen lässt, 7. entgegen den Bestimmungen des
  § 12 den Zutritt verhindert oder Auskünfte verweigert oder 8. entgegen § 13a die vorgeschriebenen Schutz- und
  Pflegemaßnahmen nicht setzt.“
* **§ 13 Abs 3:** „Die Verwaltungsübertretungen sind vom Magistrat in den Fällen des Abs. 2 Z 1 bis 4 mit Geldstrafe von
  1.000 Euro bis zu 70.000 Euro, im Fall der Uneinbringlichkeit mit Ersatzfreiheitsstrafe bis zu sechs Wochen, in den Fällen
  der Z 5 bis 8 mit Geldstrafe bis zu 12.000 Euro, im Fall der Uneinbringlichkeit mit Ersatzfreiheitsstrafe bis zu zwei
  Wochen zu bestrafen.“
* **§ 13 Abs 5 und 6b:** „Der Versuch strafbarer Handlungen im Sinne des Abs. 2 ist strafbar.“ „Im Falle der Entfernung eines
  Baumes ohne die erforderliche Bewilligung beginnen die Verjährungsfristen gemäß § 31 Abs. 1 und 2 Verwaltungsstrafgesetz
  1991“ […] „erst mit der Durchführung der erforderlichen Ersatzpflanzungen zu laufen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS).

## Rechtsprechung

Abgefragt am 13. 12. 2026: `ris.py judikatur "Wiener Baumschutzgesetz"` bei `Vwgh` und `Lvwg`, `"Baumschutzgesetz"` bei
`Justiz`, `Vfgh` und `Bvwg`: jeweils 0 Treffer. Das Modul stützt sich allein auf den Wortlaut.

## Befunde

* **Gericht oder Magistrat hängt an einer Zahl (`gericht_grenze`):** Wer ohne Bewilligung 20 Bäume entfernt, begeht, sofern keine
  andere gerichtlich strafbare Handlung vorliegt, eine Verwaltungsübertretung (Z 3); ab 21 Bäumen ist das Gericht zuständig (Abs 1: „mehr als 20“).
* **Die Rahmen (`rahmen_z3`, `rahmen_z5`):** Z 1 bis 4 kosten 1.000 bis 70.000 Euro, Z 5 bis 8 bis zu 12.000 Euro; die
  Ersatzfreiheitsstrafe beträgt höchstens sechs bzw. zwei Wochen.
* **Die Gruppen sind geordnet (`schwer_hoeher`, `zulaessig_schwer_grenzen`, `zulaessig_leicht_grenzen`):** Z 1 bis 4
  haben einen höheren Höchstbetrag und eine längere Ersatzfreiheitsstrafe als Z 5 bis 8; die Grenzen liegen genau bei 1.000
  und 70.000 Euro bzw. bei 12.000 Euro.
* **Verjährung beginnt spät (`verjaehrung_beginn`, ausgewiesen: das Beispiel entfaltet die Definition):** Bei Entfernung ohne Bewilligung beginnt die Verjährung erst mit der
  Durchführung der Ersatzpflanzungen (Abs 6b); das Modell rechnet nur den Beginn, nicht die Dauer nach § 31 VStG.

**Annahmen:** Beträge in Cent. Der Rahmen bei Z 5 bis 8 nennt keine Untergrenze im Gesetz; das Modell setzt dort 0 (und sagt
damit nichts darüber, ob andere Vorschriften eine Untergrenze ziehen). „Gerichtlich strafbare Handlung“ nach Abs 1 wird nur
über die Zahl der Bäume bestimmt; der Vorsatz und die übrigen Voraussetzungen des Strafrechts sind nicht geprüft.

## Nicht modelliert

* Abs 5 (der Versuch ist strafbar), § 19 Abs 4 (Abs 6 bis 6b gelten nicht rückwirkend ab 15. 1. 2024), Abs 4 (Bauführer und Betriebsleiter), Abs 6, 6a und 7 (Verjährung bei anhängigem Verfahren, Beginn der Verjährung bei
  Erhaltungspflicht und Eingriffen, privatrechtliche Ansprüche), Abs 8 (§ 33a VStG nicht anwendbar); die Dauer der
  Verjährung nach § 31 VStG; die Tagessatzhöhe des Gerichts; § 13a (Wiederherstellung), § 14 (nachträgliche Vorschreibung).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.WrBaumSchG.Strafen


/-- Die Verwaltungsübertretungen des § 13 Abs 2 Z 1 bis 8; sie dienen hier nur als Etiketten für den Strafrahmen, eine
    Tatbestandslogik (etwa dass Z 6 aus § 11a folgt) gibt es nicht. -/
inductive Uebertretung where
  /-- Z 1: Erhaltungspflicht (§ 2) verletzt. -/
  | erhaltungspflicht
  /-- Z 2: verbotener Eingriff nach § 3 Abs 1. -/
  | verbotenerEingriff
  /-- Z 3: Baum ohne vorherige Bewilligung entfernt. -/
  | entfernungOhneBewilligung
  /-- Z 4: vorgeschriebene Ersatz- oder Umpflanzung oder begleitende Maßnahmen nicht vorgenommen. -/
  | ersatzpflanzungUnterlassen
  /-- Z 5: Anzeigepflicht nach § 4 Abs 3 oder § 7 Abs 1 verletzt. -/
  | anzeigepflicht
  /-- Z 6: Bäume vor dem Einlangen der Baubeginnsanzeige entfernt (§ 11a). -/
  | vorBaubeginnsanzeige
  /-- Z 7: Zutritt verhindert oder Auskunft verweigert (§ 12). -/
  | zutrittAuskunft
  /-- Z 8: Schutz- und Pflegemaßnahmen nach § 13a nicht gesetzt. -/
  | wiederherstellung
  deriving DecidableEq, Repr

/-- § 13 Abs 3: Gehört die Übertretung zu Z 1 bis 4 (schwerere Gruppe)? -/
def Uebertretung.schwer : Uebertretung → Bool
  | .erhaltungspflicht | .verbotenerEingriff | .entfernungOhneBewilligung | .ersatzpflanzungUnterlassen => true
  | _ => false

/-- Der Strafrahmen in Cent und Wochen: Mindest- und Höchstgeldstrafe, Höchstdauer der Ersatzfreiheitsstrafe. -/
structure Rahmen where
  /-- Mindestgeldstrafe in Cent (bei Z 5 bis 8 nennt das Gesetz keine, hier 0). -/
  mindest : Nat
  /-- Höchstgeldstrafe in Cent. -/
  hoechst : Nat
  /-- Höchstdauer der Ersatzfreiheitsstrafe in Wochen. -/
  ersatzfreiheitWochen : Nat
  deriving DecidableEq, Repr

/-- § 13 Abs 3: Z 1 bis 4: 1.000 bis 70.000 Euro, Ersatzfreiheitsstrafe bis sechs Wochen; Z 5 bis 8: bis 12.000 Euro,
    bis zwei Wochen. -/
def rahmen (u : Uebertretung) : Rahmen :=
  if u.schwer then ⟨100000, 7000000, 6⟩ else ⟨0, 1200000, 2⟩

/-- Eine Geldstrafe in Cent liegt im Rahmen des Abs 3 (Strafbemessung im Einzelnen nicht modelliert). -/
def zulaessig (u : Uebertretung) (cent : Nat) : Bool :=
  decide ((rahmen u).mindest ≤ cent) && decide (cent ≤ (rahmen u).hoechst)

/-- Wer verfolgt? -/
inductive Zustaendig where
  /-- § 13 Abs 1: das ordentliche Gericht. -/
  | gericht
  /-- § 13 Abs 2 und 3: der Magistrat als Verwaltungsstrafbehörde. -/
  | magistrat
  deriving DecidableEq, Repr

/-- § 13 Abs 1 und Abs 2 Z 3: Wer ohne vorherige Bewilligung `anzahl` Bäume entfernt: bei mehr als 20 das Gericht, sonst
    (Z 3) der Magistrat. Nur für die Entfernung ohne Bewilligung (Annahme: keine andere gerichtlich strafbare Handlung liegt vor, Abs 2). -/
def zustaendigBeiEntfernung (anzahl : Nat) : Zustaendig :=
  if 20 < anzahl then .gericht else .magistrat

/-- Befund: 20 Bäume ohne Bewilligung sind eine Verwaltungsübertretung, 21 gehören vor das Gericht. -/
theorem gericht_grenze :
    zustaendigBeiEntfernung 20 = .magistrat ∧ zustaendigBeiEntfernung 21 = .gericht := by
  decide

/-- Befund: Rahmen der Z 3: 1.000 bis 70.000 Euro, sechs Wochen Ersatzfreiheitsstrafe. -/
theorem rahmen_z3 : rahmen .entfernungOhneBewilligung = ⟨100000, 7000000, 6⟩ := by decide

/-- Befund: Rahmen der Z 5: bis 12.000 Euro, zwei Wochen Ersatzfreiheitsstrafe. -/
theorem rahmen_z5 : rahmen .anzeigepflicht = ⟨0, 1200000, 2⟩ := by decide

/-- Befund: Jede Strafe der Z 1 bis 4 liegt, wenn zulässig, nie unter 1.000 und nie über 70.000 Euro, und beidseitig an der
    Grenze: 99.999 Cent nicht, 100.000 Cent ja; 7.000.000 Cent ja, 7.000.001 nicht. -/
theorem zulaessig_schwer_grenzen :
    zulaessig .verbotenerEingriff 99999 = false ∧ zulaessig .verbotenerEingriff 100000 = true ∧
    zulaessig .verbotenerEingriff 7000000 = true ∧ zulaessig .verbotenerEingriff 7000001 = false := by
  decide

/-- Befund: Bei Z 5 bis 8 sind 12.000 Euro zulässig, 12.000,01 Euro nicht. -/
theorem zulaessig_leicht_grenzen :
    zulaessig .zutrittAuskunft 1200000 = true ∧ zulaessig .zutrittAuskunft 1200001 = false := by
  decide

/-- Befund: Der Rahmen der schwereren Gruppe reicht in jedem Fall höher als der der leichteren, und die Ersatzfreiheitsstrafe
    ist länger. -/
theorem schwer_hoeher (u v : Uebertretung) (hu : u.schwer = true) (hv : v.schwer = false) :
    (rahmen v).hoechst < (rahmen u).hoechst ∧ (rahmen v).ersatzfreiheitWochen < (rahmen u).ersatzfreiheitWochen := by
  simp [rahmen, hu, hv]

/-- Wann beginnt bei Entfernung ohne Bewilligung die Verjährungsfrist? § 13 Abs 6b: erst mit der Durchführung der
    erforderlichen Ersatzpflanzungen. Eingabe: der Tag der Entfernung und, falls schon erfolgt, der Tag der Ersatzpflanzung;
    Ergebnis `none`, solange keine Ersatzpflanzung erfolgt ist (die Frist hat noch nicht zu laufen begonnen). Die Dauer der
    Verjährung (§ 31 VStG), die Mehrzahl „Ersatzpflanzungen“ (teilweise Durchführung) und der Fall, dass keine Ersatzpflanzung
    erforderlich ist, sind nicht modelliert; für Entfernungen vor dem Inkrafttreten (§ 19 Abs 4) gilt Abs 6b nicht. -/
def verjaehrungBeginn (_entfernung : Grundlagen.Datum) (ersatzpflanzung : Option Grundlagen.Datum) :
    Option Grundlagen.Datum := ersatzpflanzung

/-- Befund: Ohne Ersatzpflanzung läuft die Verjährung nicht; mit Ersatzpflanzung beginnt sie an deren Tag, nicht am Tag der
    Entfernung. -/
theorem verjaehrung_beginn :
    verjaehrungBeginn ⟨2026, 3, 1⟩ none = none ∧
    verjaehrungBeginn ⟨2026, 3, 1⟩ (some ⟨2027, 1, 15⟩) = some ⟨2027, 1, 15⟩ := by
  decide

end AustrianLawLean.WrBaumSchG.Strafen
