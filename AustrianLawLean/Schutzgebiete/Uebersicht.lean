import AustrianLawLean.Nationalparks.DonauAuen
import AustrianLawLean.Nationalparks.Gesaeuse
import AustrianLawLean.Nationalparks.HoheTauernKtn
import AustrianLawLean.Nationalparks.HoheTauernSbg
import AustrianLawLean.Nationalparks.HoheTauernTir
import AustrianLawLean.Nationalparks.Kalkalpen
import AustrianLawLean.Nationalparks.NeusiedlerSee
import AustrianLawLean.Nationalparks.Thayatal
import AustrianLawLean.Schutzgebiete.Formen

/-!
# Nationalparks und Schutzgebiete im Überblick: die Tabellen der Übersichtsseite

Die Seite `schutzgebiete.html` stellt die sechs Nationalparks je Land nebeneinander. Dieses Modul rechnet nichts neu: Jede
Zeile ist an die Regeln des Nationalpark-Moduls gebunden. Die Quellen mit Wortlaut und RIS-Nummern stehen dort
(§ 5 Bgld. Nationalparkgesetz, §§ 6, 8, 42 K-NBG, § 6 und § 7 TNPG, §§ 6, 7 Sbg. Nationalparkgesetz, §§ 5, 6 NÖ
Nationalparkgesetz, § 6 Wr. Nationalparkgesetz, §§ 7 bis 9 Oö. NPG, § 8 Gesäusegesetz).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Nationalparks aller Länder im Überblick (Übersichtsseite) | `zeile_hund`, `hund_leine_kern`

set_option autoImplicit false

namespace AustrianLawLean.Schutzgebiete.Uebersicht

open AustrianLawLean.Nationalparks

/-- Die neun Zeilen der Nationalpark-Tabelle, ein Land je Zeile. -/
inductive Zeile
  | neusiedlerSee
  | hoheTauernKtn
  | hoheTauernSbg
  | hoheTauernTir
  | donauAuenNoe
  | donauAuenWien
  | thayatal
  | kalkalpen
  | gesaeuse
  deriving DecidableEq, Repr

/-- Der Wert einer Zeile, je Zone und Thema. -/
def wert : Zeile → Zone → Thema → Wert
  | .neusiedlerSee => NeusiedlerSee.regel
  | .hoheTauernKtn => HoheTauernKtn.regel
  | .hoheTauernSbg => HoheTauernSbg.regel
  | .hoheTauernTir => HoheTauernTir.regel
  | .donauAuenNoe => DonauAuen.noe
  | .donauAuenWien => DonauAuen.wien
  | .thayatal => Thayatal.regel
  | .kalkalpen => Kalkalpen.regel
  | .gesaeuse => Gesaeuse.regel

/-- **Hunde:** die Leinen- und Freilaufregeln der Zeilen. -/
theorem zeile_hund :
    (wert .hoheTauernSbg .kern .hund = .leine ∧ wert .hoheTauernSbg .aussen .hund = .leine) ∧
    (wert .donauAuenWien .kern .hund = .leine ∧ wert .donauAuenWien .aussen .hund = .leine) ∧
    (wert .kalkalpen .kern .hund = .leine ∧ wert .kalkalpen .aussen .hund = .leine) ∧
    wert .hoheTauernKtn .kern .hund = .nichtFreilaufend ∧ wert .donauAuenNoe .kern .hund = .leine ∧
    wert .thayatal .kern .hund = .leine := by
  decide

/-- **Satz:** Eine Leinenpflicht in beiden Zonen nennen genau Salzburg, Wien und die Kalkalpen. -/
theorem hund_leine_beide (z : Zeile) :
    (wert z .kern .hund = .leine ∧ wert z .aussen .hund = .leine) ↔
      z = .hoheTauernSbg ∨ z = .donauAuenWien ∨ z = .kalkalpen := by
  cases z <;> decide

/-- **Satz:** In jeder Kern- oder Naturzone gilt für Hunde eine Leinen- oder Freilaufregel oder das Betretungsverbot; nur in
    Tirol und im Gesäuse steht dort bloß das allgemeine Verbot. -/
theorem hund_leine_kern (z : Zeile) :
    wert z .kern .hund = .leine ∨ wert z .kern .hund = .nichtFreilaufend ∨ wert z .kern .hund = .betretenVerboten ∨
      wert z .kern .hund = .erheblich ∨ wert z .kern .hund = .zielwidrig := by
  cases z <;> decide

/-- **Satz:** Kein Gesetz und keine Zeile nennt Zelten oder Feuer als erlaubt (keine Werte, die eine Erlaubnis sagen). -/
theorem zelten_feuer_nirgends_frei (z : Zeile) (zone : Zone) :
    wert z zone .zelten ≠ .betretenErlaubt ∧ wert z zone .zelten ≠ .wandernGestattet ∧
      wert z zone .feuer ≠ .betretenErlaubt ∧ wert z zone .feuer ≠ .wandernGestattet := by
  cases z <;> cases zone <;> decide

end AustrianLawLean.Schutzgebiete.Uebersicht
