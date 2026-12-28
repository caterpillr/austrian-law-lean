import AustrianLawLean.KflG.Berufszugang
import AustrianLawLean.KflG.Erloeschen
import AustrianLawLean.KflG.Haltestellen
import AustrianLawLean.KflG.Pflichten

/-!
# Fragen: Kraftfahrlinien (Busse im Linienverkehr)

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Kraftfahrlinien

open AustrianLawLean.KflG

/-- **Frage:** Ich will am Abend als Fahrgast in ein Anrufsammeltaxi an einer Bushaltestelle steigen, nach Betriebsschluss der Linie. Erlaubt das Kraftfahrliniengesetz, dass das Taxi dort abfährt?
**Antwort:** Ja. Anrufsammeltaxis dürfen die Haltestelle außerhalb der Betriebszeiten der Linie als Abfahrtsstelle benützen (§ 38 Abs 2 KflG). Halte- und Parkverbote der StVO sind nicht geprüft. -/
theorem frage_ast_nach_betriebsschluss :
    Haltestellen.haltestellennutzungAm ⟨2026, 3, 1⟩ .anrufsammeltaxi false false = some .abfahrtsstelleErlaubt := by decide

/-- **Frage:** Darf ein gewöhnliches Taxi an einer Bushaltestelle Fahrgäste anwerben?
**Antwort:** Nein, das ist dem Taxigewerbe nicht gestattet (§ 38 Abs 2 KflG). -/
theorem frage_taxi_anwerben : Haltestellen.haltestellennutzungAm ⟨2026, 3, 1⟩ .taxi false true = some .anwerbenVerboten := by decide

/-- **Frage:** Das Haltestellenschild vor meinem Haus steht 20 cm vom Fahrbahnrand. Entspricht das dem Gesetz?
**Antwort:** Nein, mindestens 30 cm sind vorgeschrieben (§ 34 Abs 3 KflG). -/
theorem frage_schild_abstand :
    Haltestellen.zeichenPruefung ⟨2026, 3, 1⟩ { Haltestellen.musterZeichen with abstandFahrbahnCm := 20 } = some .mangelhaft := by decide

/-- **Frage:** Der Buslinie wurde die Haltestelle aufgelassen. Muss das Unternehmen das Schild entfernen?
**Antwort:** Ja, wenn es nicht zu einem Übergang der Genehmigung nach § 33 Abs 1b gekommen ist (§ 34 Abs 4 KflG). -/
theorem frage_schild_entfernen : Haltestellen.zeichenpflicht ⟨2026, 3, 1⟩ false true false false = some .entfernen := by decide

/-- **Frage:** Der Konzessionsinhaber ist gestorben. Erlischt die Konzession auch dann, wenn die Erben das Fortbetriebsrecht anzeigen?
**Antwort:** Nein, dann erlischt sie durch den Tod nicht (§ 27 Z 1 KflG). Das Fortbetriebsrecht einer natürlichen Person endet aber spätestens nach sechs Monaten, mit genehmigter Verlängerung nach neun, wenn bis dahin kein
Verkehrsleiter bestellt ist (§ 28 Abs 1 KflG). -/
theorem frage_tod_fortbetrieb : Erloeschen.erlischtAm ⟨2026, 3, 1⟩ (.tod true) = some .besteht := by decide

/-- **Frage:** Kann ein Unternehmen seine Kraftfahrlinienkonzession einfach verkaufen?
**Antwort:** Offen. § 28 Abs 3 regelt nur Umgründungen wie Verschmelzung und Spaltung; über den bloßen Verkauf sagt die Bestimmung nichts. -/
theorem frage_verkauf : Erloeschen.uebertragungAm ⟨2026, 3, 1⟩ .verkauf .ja true = some .nichtGeregelt := by decide

/-- **Frage:** Ich habe mich wegen einer Busfahrt beim Unternehmen beschwert und mein Fahrgastrecht aus der EU-Busverordnung 181/2011 sei verletzt worden, und seit über drei Monaten nichts gehört. Kann ich zur Agentur für Passagier- und Fahrgastrechte gehen?
**Antwort:** Ja, nach Ablauf von drei Monaten ab Eingang ohne endgültige Antwort. Dieser Weg steht nur bei behaupteten Verstößen gegen die VO (EU) Nr. 181/2011 offen (§ 32b Abs 1 und 2 KflG). -/
theorem frage_beschwerde_ohne_antwort :
    Pflichten.beschwerdeZulaessig .ja true false false ⟨2026, 3, 10⟩ ⟨2026, 6, 11⟩ = some .ja := by decide +kernel

/-- **Frage:** Darf ich mich schon zwei Wochen nach meiner Beschwerde an die Agentur wenden, wenn das Unternehmen noch nicht geantwortet hat?
**Antwort:** Nein, die drei Monate laufen noch. Angenommen ist, dass die Einigung nicht schon gescheitert ist (§ 32b Abs 2 KflG). -/
theorem frage_beschwerde_zu_frueh :
    Pflichten.beschwerdeZulaessig .ja true false false ⟨2026, 3, 10⟩ ⟨2026, 3, 24⟩ = some .nein := by decide +kernel

/-- **Frage:** Eine Buslinie fällt 24 Stunden aus, sonst ist nichts Besonderes passiert. Muss das Unternehmen das der Aufsichtsbehörde anzeigen?
**Antwort:** Nein, nach Z 2 erst bei Störungen von mehr als 24 Stunden; angenommen ist, dass das Vorkommnis auch nicht von besonderer Bedeutung nach Z 3 ist (§ 42 Abs 1 KflG). -/
theorem frage_stoerung : Pflichten.anzuzeigenAm ⟨2026, 3, 1⟩ (.stoerung (24 * 60) .nein) = some .nein := by decide

/-- **Frage:** Ich wurde zu 200 Tagessätzen verurteilt, die Strafe ist noch nicht getilgt und in der Strafregisterauskunft sichtbar. Gelte ich als zuverlässig für eine Buskonzession?
**Antwort:** Nein, mehr als 180 Tagessätze schließen die Zuverlässigkeit aus (§ 9 Abs 2 Z 1 KflG). -/
theorem frage_tagessaetze : Berufszugang.zuverlaessigAm ⟨2026, 3, 1⟩ { Berufszugang.musterUnbescholten with tagessaetze := 200 } = some .nein := by decide

/-- **Frage:** Braucht eine GmbH, die eine Buslinie betreiben will, einen Verkehrsleiter?
**Antwort:** Ja, ein Berechtigungswerber, der keine natürliche Person ist, muss einen Verkehrsleiter benennen (§ 10a Abs 1 KflG). -/
theorem frage_gmbh_verkehrsleiter : Berufszugang.verkehrsleiterNoetigAm ⟨2026, 3, 1⟩ false true = some true := by decide

end AustrianLawLean.Fragen.Kraftfahrlinien
