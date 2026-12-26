import AustrianLawLean.Grundlagen.Datum

/-!
# Notariatsaktspflicht (§ 1 Notariatsaktsgesetz)

Fassung: RIS, geltende Fassung vom 26. Dezember 2026, CC BY 4.0, Notariatsaktsgesetz (Gesetzesnummer `10001679`): § 1 (`NOR40108891`).

Zitate:
* **§ 1 NotAktG:** „Die Giltigkeit der nachbezeichneten Verträge und Rechtshandlungen ist durch die Aufnahme eines Notariatsactes über dieselben bedingt:“
  * lit a: „Ehepacten;“
  * lit b: „zwischen Ehegatten geschlossene Kauf-, Tausch-, Renten- und Darlehensverträge und Schuldbekenntnisse, welche von einem Ehegatten dem anderen abgegeben werden;“
  * lit d: „Schenkungsverträge ohne wirkliche Uebergabe;“
  * lit e: „alle von Blinden in eigener Person errichteten Urkunden über Rechtsgeschäfte unter Lebenden.“
* **§ 1 Abs 3 NotAktG:** „Ein Notariatsakt nach Abs. 1 lit. e ist nicht erforderlich“
  * Z 1: „für Rechtsgeschäfte des täglichen Lebens und für bankübliche Verträge über die Eröffnung von Girokonten;“
  * Z 2: „für andere Rechtsgeschäfte, ausgenommen Bürgschaftserklärungen, wenn der blinde Mensch dem Vertragspartner ausdrücklich erklärt, auf die Einhaltung der Formvorschrift des Abs. 1 lit. e zu verzichten.“
* **§ 1 Abs 4 NotAktG:** „Auf die Ungültigkeit eines Rechtsgeschäftes wegen Fehlens des nach § 1 Abs. 1 lit. e erforderlichen Notariatsaktes kann sich nur die behinderte Person berufen.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Lesart

Nicht modelliert: lit c (aufgehoben), der zweite Satz des Abs 1 (andere Formvorschriften bleiben unberührt) und die
Folge für die Person, die sich nach Abs 4 nicht berufen kann. Keine Rechtsprechung abgefragt. Keine Rechtsauskunft.
Siehe README.
-/

-- Modultabelle: § 1 Notariatsaktsgesetz (Ehepakte, Verträge zwischen Ehegatten, Schenkung ohne Übergabe, Blinde) | `ehegattenvertrag_braucht_notariatsakt`, `schenkung_mit_uebergabe_ohne`

/-! @nicht-modelliert 10001679/p1/litc: aufgehoben (BGBl. I Nr. 75/2009). -/

namespace AustrianLawLean.NotariatsaktsG.Pflicht

/-- Die Geschäfte, die § 1 Abs 1 nennt. -/
inductive Geschaeft where
  /-- lit a: Ehepakte. -/
  | ehepakt
  /-- lit b: Kauf-, Tausch-, Renten- oder Darlehensvertrag oder Schuldbekenntnis zwischen Ehegatten. -/
  | zwischenEhegatten
  /-- lit d: Schenkungsvertrag; `uebergabe` sagt, ob wirklich übergeben wurde. -/
  | schenkung (uebergabe : Bool)
  /-- lit e: Urkunde eines blinden Menschen über ein Rechtsgeschäft unter Lebenden. -/
  | urkundeBlinder (taeglichesLebenOderGirokonto buergschaft verzichtErklaert : Bool)
  deriving DecidableEq, Repr

/-- § 1 Abs 1 und 3: Ist der Notariatsakt Bedingung der Gültigkeit?
    @key 10001679/p1/t1/satz1
    @key 10001679/p1/lita
    @key 10001679/p1/litb
    @key 10001679/p1/litd
    @key 10001679/p1/lite
    @key 10001679/p1/abs3 -/
def noetig : Geschaeft → Bool
  | .ehepakt => true
  | .zwischenEhegatten => true
  | .schenkung uebergabe => !uebergabe
  | .urkundeBlinder alltag buergschaft verzicht => !(alltag || (!buergschaft && verzicht))

/-- Wer sich auf den Formmangel berufen will. -/
inductive Beteiligter where
  | behindertePerson
  | vertragspartner
  deriving DecidableEq, Repr

/-- § 1 Abs 4: Wer sich auf das Fehlen des Notariatsakts nach lit e berufen kann.
    @key 10001679/p1/abs4 -/
def berufungNachAbs4 : Beteiligter → Bool
  | .behindertePerson => true
  | .vertragspartner => false

/-- Kauf, Tausch, Rente und Darlehen zwischen Ehegatten brauchen den Notariatsakt, ebenso Ehepakte. -/
theorem ehegattenvertrag_braucht_notariatsakt : noetig .zwischenEhegatten = true ∧ noetig .ehepakt = true := by decide

/-- Eine Schenkung mit wirklicher Übergabe braucht keinen Notariatsakt, eine ohne sie schon. -/
theorem schenkung_mit_uebergabe_ohne : noetig (.schenkung true) = false ∧ noetig (.schenkung false) = true := by decide

/-- Blinde: Alltagsgeschäfte ohne Notariatsakt; der Verzicht hilft, außer bei der Bürgschaft. -/
theorem blinde_verzicht (buergschaft : Bool) :
    noetig (.urkundeBlinder true buergschaft false) = false ∧ noetig (.urkundeBlinder false false true) = false ∧
    noetig (.urkundeBlinder false true true) = true ∧ noetig (.urkundeBlinder false false false) = true := by
  cases buergschaft <;> decide

/-- Nur die behinderte Person kann sich nach Abs 4 berufen. -/
theorem nur_behinderte_person :
    berufungNachAbs4 .behindertePerson = true ∧ berufungNachAbs4 .vertragspartner = false := by decide

end AustrianLawLean.NotariatsaktsG.Pflicht
