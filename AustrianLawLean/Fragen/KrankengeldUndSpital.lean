import AustrianLawLean.ASVG.Heilbehelfe137
import AustrianLawLean.ASVG.KrankengeldLuecken138
import AustrianLawLean.ASVG.Wiedereingliederung143d
import AustrianLawLean.ASVG.Anstaltspflege144
import AustrianLawLean.ASVG.Zahn153
import AustrianLawLean.ASVG.RehaKur154a
import AustrianLawLean.ASVG.Mutterschaft157

/-!
# Fragen: Krankengeld, Spital, Zahnspange und Reha

Alltagsfragen an die Module zu den §§ 137 bis 168 ASVG (Österreich). Die Antworten gelten im Modell (siehe Dateikopf der Module). Ob
eine Krankheit Behandlung erfordert, ob eine Fehlstellung erheblich ist oder ob etwas Folge eines Rausches ist, entscheiden Ärztinnen,
Ärzte, Versicherungsträger und Gerichte; das Modell nimmt es als Eingabe. Keine Rechtsauskunft. Siehe README.
-/

set_option autoImplicit false

namespace AustrianLawLean.Fragen.KrankengeldUndSpital

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Behelfe und Krankengeld -/

open ASVG.Heilbehelfe137 in
/-- **Frage:** Zahlt Ihnen die österreichische Krankenkasse die neue Brille ganz?
    **Antwort:** Nein. Von einer Brille für 500 Euro tragen Sie 2026 als erwachsene versicherte Person ohne Befreiung mindestens 138,60 Euro selbst
    (§ 137 Abs 2a ASVG). Kostet sie nicht mehr als diesen Betrag, zahlt die Kasse nichts. Die Satzung darf den Zuschuss zusätzlich
    deckeln, und Gleitsichtgläser werden nicht übernommen. -/
theorem frage_neue_brille :
    brille false 2026 50000 = some ⟨36140, 13860⟩ ∧ brille false 2026 13860 = some ⟨0, 13860⟩ ∧
    (glaeser true false 2026 50000).map (·.kasse) = some 0 := by
  decide

open ASVG.KrankengeldLuecken138 in
/-- **Frage:** Sie haben sich in Österreich betrunken verletzt und sind deshalb arbeitsunfähig. Bekommen Sie Krankengeld?
    **Antwort:** Nein, wenn die Verletzung eine unmittelbare Folge der Trunkenheit ist (§ 142 Abs 1 ASVG). Die Versagung betrifft das
    Krankengeld. Ob die Folge unmittelbar ist, wird im Einzelfall beurteilt. -/
theorem frage_betrunken_verletzt :
    versagt nein false ja = ja ∧ versagt nein false nein = nein ∧ versagt nein false offen = offen := by
  decide

open ASVG.KrankengeldLuecken138 in
/-- **Frage:** Ihr Krankengeld in Österreich ist ausgeschöpft. Bekommen Sie bei derselben Krankheit bald wieder welches?
    **Antwort:** Nicht unbedingt. Nötig sind davor mindestens 13 Wochen Versicherung mit Krankengeldanspruch oder 52 Wochen sonstige
    gesetzliche Krankenversicherung; beides lässt sich anteilig zusammenrechnen (§ 139 Abs 4 ASVG). Auch dann müssen die übrigen
    Voraussetzungen vorliegen. -/
theorem frage_krankengeld_ausgeschoepft :
    sperreEntfaellt 90 0 = false ∧ sperreEntfaellt 91 0 = true ∧ sperreEntfaellt 0 364 = true ∧ sperreEntfaellt 60 124 = true := by
  decide

open ASVG.Wiedereingliederung143d in
/-- **Frage:** Sie fangen in Österreich nach langer Krankheit in Teilzeit an. Bekommen Sie zum Lohn noch Geld von der Kasse?
    **Antwort:** Ja, wenn die Teilzeit wirksam vereinbart und vorher bewilligt ist und Sie weder Rehabilitationsgeld noch eine
    Eigenpension (außer Teilpension) beziehen; nach dem Ende gilt eine Sperre von 18 Monaten. Bei Halbierung der Arbeitszeit
    sind es 50 Prozent des erhöhten Krankengeldes (§ 143d ASVG), bei 48 Euro am Tag also
    24 Euro. Voraussetzung sind unter anderem sechs Wochen Krankenstand davor. -/
theorem frage_teilzeit_nach_krankheit :
    tagesbetrag 4800 500 = some 2400 ∧
    anspruch ⟨42, 500, true, ja⟩ ⟨2026, 3, 1⟩ ⟨2026, 8, 31⟩ ⟨2026, 4, 1⟩ true false false false false false = ja ∧
    anspruch ⟨41, 500, true, ja⟩ ⟨2026, 3, 1⟩ ⟨2026, 8, 31⟩ ⟨2026, 4, 1⟩ true false false false false false = nein ∧
    anspruch ⟨42, 500, true, ja⟩ ⟨2026, 3, 1⟩ ⟨2026, 8, 31⟩ ⟨2026, 4, 1⟩ false false false false false false = nein := by
  decide +kernel

/-! ## Spital und Pflege -/

open ASVG.Anstaltspflege144 in
/-- **Frage:** Ihre Mutter braucht in Österreich keine ärztliche Behandlung mehr, nur noch Pflege. Zahlt die Kasse das Spital weiter?
    **Antwort:** Nein. Ohne Notwendigkeit ärztlicher Behandlung gibt es keine Anstaltspflege (§ 144 Abs 3 ASVG). Ob noch Behandlung
    nötig ist, beurteilen die Ärztinnen und Ärzte. Pflegegeld und andere Hilfen sind eine eigene Frage. -/
theorem frage_nur_noch_pflege : ∀ pflege : Wertung, aerztlichBedingt nein pflege = nein := asvg_pflegefall_nein

open ASVG.Anstaltspflege144 in
/-- **Frage:** Bekommen Sie in Österreich nach dem Spital Pflege zu Hause von der Krankenkasse?
    **Antwort:** Ja, medizinische Hauskrankenpflege, wenn sie ärztlich angeordnet und Behandlung nötig ist (§ 151 ASVG). Grundpflege
    und Haushalt gehören nicht dazu. Ab dem 29. Tag derselben Erkrankung braucht es eine chefärztliche Bewilligung. -/
theorem frage_pflege_daheim :
    hauskrankenpflege ja ja true false .medizinischOderQualifiziert 28 false = ja ∧
    hauskrankenpflege ja ja true false .medizinischOderQualifiziert 29 false = nein ∧
    hauskrankenpflege ja ja true false .medizinischOderQualifiziert 29 true = ja ∧
    hauskrankenpflege ja ja true false .grundpflege 1 false = nein ∧
    hauskrankenpflege ja ja true false .haushalt 1 false = nein ∧
    hauskrankenpflege ja ja false false .medizinischOderQualifiziert 1 false = nein := by
  decide

/-! ## Zahnspange und Reha -/

open ASVG.Zahn153 in
/-- **Frage:** Bekommt Ihr Kind in Österreich eine Zahnspange von der Krankenkasse?
    **Antwort:** Ja, bis zum 18. Geburtstag, wenn eine erhebliche Zahn- oder Kieferfehlstellung vorliegt (§ 153a Abs 1 ASVG). Ohne
    erhebliche Fehlstellung gibt es diese Sachleistung nicht. Ob sie erheblich ist, wird fachlich beurteilt. -/
theorem frage_zahnspange :
    spange ⟨2012, 5, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ ja = ja ∧ spange ⟨2012, 5, 1⟩ ⟨2026, 3, 1⟩ ⟨2026, 3, 1⟩ nein = nein := by
  decide +kernel

open ASVG.RehaKur154a in
/-- **Frage:** Müssen Sie in Österreich 2026 bei einer Reha auf Kosten der Kasse selbst etwas zahlen?
    **Antwort:** Ja. Je nach Einkommen sind es 11,06, 18,96 oder 26,87 Euro je Verpflegstag, ab 2027 11,57 bis 28,11 Euro (§ 154a
    Abs 7 ASVG). Eingehoben wird das
    für höchstens 28 Tage im Kalenderjahr. Bei besonderer sozialer Schutzbedürftigkeit kann es weniger oder nichts sein. -/
theorem frage_reha_zuzahlung :
    zuzahlungTag 2026 1 = some 1106 ∧ zuzahlungTag 2026 2 = some 1896 ∧ zuzahlungTag 2026 3 = some 2687 ∧
    zuzahlungTag 2027 1 = some 1157 ∧ zuzahlungTag 2027 3 = some 2811 ∧
    zuzahlungspflichtigeTage 0 40 = 28 ∧ zuzahlung 2026 200000 true true = none := by
  decide +kernel

/-! ## Geburt -/

open ASVG.Mutterschaft157 in
/-- **Frage:** Zahlt die Kasse in Österreich nach der Geburt das Spital so lange, wie Sie möchten?
    **Antwort:** Nein. Die Spitalspflege zur Entbindung gibt es längstens zehn Tage (§ 161 Abs 1 ASVG). Macht danach eine Krankheit
    Behandlung im Spital nötig, richtet sich das nach den Regeln für die Anstaltspflege. -/
theorem frage_spital_nach_geburt : entbindungsTage 14 = (10, 4) ∧ entbindungsTage 3 = (3, 0) := by
  decide

open ASVG.Mutterschaft157 in
/-- **Frage:** Haben Sie in Österreich nach einer Fehlgeburt Anspruch auf eine Hebamme?
    **Antwort:** Ja, wenn die Fehlgeburt nach Vollendung der 18. Schwangerschaftswoche eintritt (§ 158 Abs 6 ASVG). Für eine frühere
    Fehlgeburt sagt diese Bestimmung nichts. -/
theorem frage_hebamme_nach_fehlgeburt : hebammeBeiFehlgeburt 18 = ja ∧ hebammeBeiFehlgeburt 17 = offen := by
  decide

end AustrianLawLean.Fragen.KrankengeldUndSpital
