import AustrianLawLean.ASVG.Dienstgebermeldung34
import AustrianLawLean.ASVG.Dienstgeber35
import AustrianLawLean.ASVG.Entgelt49
import AustrianLawLean.ASVG.Grundlage44
import AustrianLawLean.ASVG.Beitragssaetze51
import AustrianLawLean.ASVG.Faelligkeit58

/-!
# Fragen: Anmeldung, Entgelt und Beiträge

Beispielfragen an die Module zu §§ 33 bis 58 ASVG. Die Antworten gelten im Modell (siehe Dateikopf der Module).
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.BeitraegeUndMeldungen

open AustrianLawLean.ASVG
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- **Frage:** Zählt mein Trinkgeld in Österreich für die Sozialversicherung?
    **Antwort:** Ja. Trinkgeld von Gästen ist Entgelt, wenn Sie es wegen Ihres Dienstverhältnisses bekommen. Gibt es für Ihren
    Erwerbszweig eine Pauschale, wird höchstens sie angesetzt. Ab 2026 gelten dabei die alten Pauschalen weiter, bis neue
    festgesetzt sind. -/
theorem frage_trinkgeld :
    Entgelt49.istEntgelt false .ja = .ja ∧ Entgelt49.istEntgelt false .nein = .nein ∧
    Grundlage44.pauschaleMassgeblich ⟨2026, 3, 1⟩ none = some .alteFestsetzung := by decide

/-- **Frage:** Mein Chef in Österreich meldet mich nicht an. Muss ich das selbst tun?
    **Antwort:** In der Regel nicht, die Anmeldung ist Pflicht des Arbeitgebers, und zwar vor Arbeitsantritt. Selbst melden
    müssen Sie sich, wenn der Arbeitgeber in Österreich keine Betriebsstätte hat (und EU-Recht nicht gilt), diplomatisch
    bevorrechtet ist oder Sie mit Dienstleistungsscheck bezahlt. Das gilt auch für Vorstandsmitglieder bestimmter Unternehmen
    und für Personen, die Heimarbeitern gleichgestellt sind. -/
theorem frage_nicht_bei_kasse_angemeldet :
    Dienstgeber35.dienstnehmerMeldetSelbst false false false false = false ∧
    Dienstgeber35.dienstnehmerMeldetSelbst false true false false = true ∧
    Dienstgeber35.dienstnehmerMeldetSelbst false true true false = false ∧
    Dienstgeber35.meldetSelbst36 true false = true ∧ Dienstgeber35.meldetSelbst36 false true = true ∧
    Dienstgebermeldung34.anmeldungVorArbeitsantritt ⟨2027, 3, 1⟩ ⟨2027, 3, 2⟩ = .nein := by decide

/-- **Frage:** Wie viel zahlt mein Arbeitgeber in Österreich für die Pensions-, Kranken- und Unfallversicherung zusätzlich zum
    Bruttolohn?
    **Antwort:** 12,55 % für die Pension, 3,78 % für die Krankenversicherung und 1,1 % für die Unfallversicherung, zusammen
    17,43 % (bis zur Höchstbeitragsgrundlage). Bei Lehrlingen sind es für die Krankenversicherung nur 1,68 %, und der
    Unfallbeitrag fällt weg. Ab 60 Jahren fällt der Unfallbeitrag auch weg. Weitere Abgaben wie die Arbeitslosenversicherung
    kommen dazu. -/
theorem frage_dienstgeberanteil :
    Beitragsgrundlage.pvDg + (Beitragssaetze51.kvAnteile false).2 + Beitragssaetze51.uvVomDienstgeber false false = 1743 ∧
    (Beitragssaetze51.kvAnteile true).2 = 168 ∧
    Beitragssaetze51.uvVomDienstgeber false true = 0 ∧ Beitragssaetze51.uvVomDienstgeber true false = 0 := by decide

/-- **Frage:** Sind Essensgutscheine in Österreich beitragsfrei?
    **Antwort:** Ja, bis 8 € je Arbeitstag, wenn sie nur für Mahlzeiten aus einem Gasthaus oder von einem Lieferdienst
    eingelöst werden können. Kann man damit auch Lebensmittel kaufen, sind nur 2 € je Arbeitstag frei. Der Teil darüber ist
    Entgelt. -/
theorem frage_essensgutschein :
    Entgelt49.freierBetrag ⟨2027, 1, 1⟩ (.gutscheinGaststaette 1000) = some 800 ∧
    Entgelt49.freierBetrag ⟨2027, 1, 1⟩ (.gutscheinLebensmittel 1000) = some 200 ∧
    Entgelt49.freierBetrag ⟨2027, 1, 1⟩ (.gutscheinGaststaette 500) = some 500 := by decide

/-- **Frage:** Ich habe in Österreich einen Job mit Vollversicherung und daneben einen geringfügigen. Muss ich nachzahlen?
    **Antwort:** Ja, für den geringfügigen Job zahlen Sie einen Pauschalbeitrag von 14,12 % für Kranken- und
    Pensionsversicherung. Sie schulden ihn selbst, nicht Ihr Arbeitgeber. -/
theorem frage_geringfuegig_nachzahlen :
    Beitragssaetze51.pauschalSatz true false = some 1412 ∧ Faelligkeit58.schuldner false true true = .dienstnehmer := by decide

/-- **Frage:** Bekommt ein kleiner Betrieb in Österreich Geld, wenn jemand lange krank ist?
    **Antwort:** Ja, wenn er im Vorjahr im Schnitt höchstens 50 Leute beschäftigt hat und sie bei der AUVA unfallversichert
    sind. Bei Krankheit über zehn Tage gibt es ab dem elften Tag 50 % des fortgezahlten Entgelts, bei höchstens zehn Leuten
    75 %. Nach Unfällen gilt das schon ab dem ersten Tag, wenn die Person mehr als drei Tage ausfällt. Es gibt Geld für
    höchstens sechs Wochen im Jahr. -/
theorem frage_zuschuss_kleinbetrieb :
    Beitragssaetze51.zuschussSatz true 80 = some 75 ∧ Beitragssaetze51.zuschussSatz true 300 = some 50 ∧
    Beitragssaetze51.zuschussSatz true 501 = none ∧ Beitragssaetze51.zuschussTage false 30 30 0 = 20 ∧
    Beitragssaetze51.zuschussTage true 4 4 0 = 4 ∧ Beitragssaetze51.zuschussTage false 100 100 0 = 42 := by decide

/-- **Frage:** Bis wann muss ein Betrieb in Österreich die Sozialversicherungsbeiträge zahlen?
    **Antwort:** Rechnet der Betrieb selbst ab, sind die Beiträge am Monatsende fällig. Schreibt die Kasse sie vor, sind sie mit
    Ablauf des zweiten Werktags nach Aufgabe der Vorschreibung zur Post fällig, bei Übergabe durch die Kasse sofort. Danach
    haben Sie in Österreich 15 Tage, sonst fallen Verzugszinsen an. Kommt die Zahlung bis drei Tage später, bleibt das ohne
    Folgen. -/
theorem frage_einzahlung :
    Faelligkeit58.faellig 2027 1 false = ⟨2027, 1, 31⟩ ∧ Faelligkeit58.einzahlungsEnde ⟨2027, 1, 31⟩ = ⟨2027, 2, 15⟩ ∧
    Faelligkeit58.einzahlungFolgenlos ⟨2027, 1, 31⟩ ⟨2027, 2, 18⟩ = .ja ∧
    Faelligkeit58.einzahlungFolgenlos ⟨2027, 1, 31⟩ ⟨2027, 3, 1⟩ = .nein ∧
    Faelligkeit58.faelligVorgeschrieben true (.post ⟨2027, 3, 4⟩) = ⟨2027, 3, 6⟩ ∧
    Faelligkeit58.faelligVorgeschrieben true (.organ ⟨2027, 3, 4⟩) = ⟨2027, 3, 4⟩ := by decide +kernel

end AustrianLawLean.Fragen.BeitraegeUndMeldungen
