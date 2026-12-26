import AustrianLawLean.MSchG.Schutzfristen
import AustrianLawLean.MSchG.Entlassungsschutz
import AustrianLawLean.ASVG.Wochengeld
import AustrianLawLean.KBGG.Kinderbetreuungsgeld

/-!
# Fall 1.13: Kaiserschnitt, Wochengeld und der Chef, der nichts wusste

## Sachverhalt

Marlene arbeitet seit fünf Jahren als Angestellte einer Grazer Steuerberatungskanzlei (Monatsgehalt
brutto 3 000 Euro, netto 2 400 Euro, 14 Gehälter im Jahr). Ihr Kind soll laut ärztlichem Zeugnis am
Mittwoch, dem 14. Oktober 2026, kommen; die Ärztin plant einen Kaiserschnitt genau an diesem Tag, und so
geschieht es. Im Juni hat Marlene ihren Urlaubszuschuss (ein Monatsbezug, brutto 3 000 Euro) bekommen. Am
1. Dezember 2026 kündigt die Kanzlei ihr Dienstverhältnis, obwohl sie die Geburt kennt. Eine zweite
Variante: Das Kind wäre am 30. September 2026 (14 Tage vor dem Termin) per Kaiserschnitt gekommen.

Nina putzt in derselben Kanzlei geringfügig (400 Euro im Monat, bei der Gebietskrankenkasse nach § 19a ASVG
selbstversichert). Ihr Termin ist der 4. November 2026, ihr Kind kommt am 9. November, fünf Tage später und
ohne Kaiserschnitt. Ihr Chef weiß nichts von der Schwangerschaft und entlässt sie Ende Oktober wegen
wiederholten Zuspätkommens. Hätte Nina nicht selbstversichert sein wollen, wäre sie nur
unfallversichert gewesen.

Wie lange dauern die Beschäftigungsverbote, wie lange und in welcher Höhe gibt es Wochengeld, wann beginnt
und endet die Karenz, und was bekommt Marlene danach an einkommensabhängigem Kinderbetreuungsgeld? Ist die
Kündigung von Marlene gültig, und wäre sie es am 15. Februar 2027? Ist Ninas Entlassung gültig, wenn ihr Chef von der Schwangerschaft nichts weiß?

## Was der Fall zeigt

Drei Teile des Mutterschutzes (Beschäftigungsverbote, Wochengeld, Kündigungs- und Entlassungsschutz) und
das Kinderbetreuungsgeld greifen ineinander. Der Fall schließt an Fall 1.1 an, der das Wochengeld selbst
offen ließ.
* **Fristen tagesgenau (`marlene_fristen`):** Die Achtwochenfrist beginnt 56 Tage vor dem Termin, also am
  19. August 2026. Der Kaiserschnitt macht aus acht Wochen nach der Entbindung zwölf (84 Tage), das
  Beschäftigungsverbot und das Wochengeld enden am 6. Jänner 2027, zusammen 141 Tage (56 vor der Geburt,
  der Geburtstag, 84 danach). Die Karenz schließt am 7. Jänner 2027 an und reicht bis zum Ende des 22.
  Lebensmonats am 13. August 2028 (Annahme der Zählung der Lebensmonate, siehe `MSchG/Schutzfristen`).
* **Wochengeld aus dem Netto der letzten drei Monate (`marlene_wochengeld`):** Der Versicherungsfall der
  Mutterschaft tritt am 19. August ein; der Zeitraum sind die Kalendermonate Mai bis Juli (92 Tage). Netto
  7 200 Euro, dazu 14 Prozent für den Urlaubszuschuss (die Sonderzahlung ist nicht größer als ein
  Monatsbezug; Satzung der ÖGK § 45): 8 208 Euro durch 92 Tage, abgerundet 89,21 Euro täglich, in 141 Tagen
  12 578,61 Euro. Weil der Zuschlag nur den Durchschnitt erhöht, bleibt vom Gehalt (netto 80 Euro am Tag)
  ein Plus von 9,21 Euro je Tag: Das Wochengeld ist höher als der Nettotagesverdienst (OGH RS0117195:
  Durchschnittsprinzip).
* **Kinderbetreuungsgeld danach (`marlene_kbg`):** Das einkommensabhängige Kinderbetreuungsgeld beträgt
  80 Prozent des Wochengeldes, 71,36 Euro täglich. Solange Wochengeld bezogen wird, ruht es (§ 6 KBGG im
  Modell `ausgezahltBeiWochengeld`): in den 141 Tagen wird nichts ausgezahlt, weil das Wochengeld höher ist.
* **Frühere Geburt, dieselbe Länge (`marlene_variante_frueher`):** Käme das Kind schon am 30. September per
  Kaiserschnitt, wäre die Achtwochenfrist um 14 Tage verkürzt. Der Wortlaut des § 5 Abs 1 lässt offen, ob
  zu den zwölf Wochen die Verkürzung hinzukommt; der OGH rechnet sie dazu (RS0106549): zwölf plus zwei Wochen
  (`Mutterschutz.schutzfristNachWochen true 2 = 14`), also 84 plus 14 gleich 98 Tage nach der Geburt,
  zusammen wieder 141 Tage.
* **Kündigung (`marlene_kuendigung`):** Weil die Kanzlei die Geburt kennt und das Gericht nicht vorher
  zugestimmt hat, ist die Kündigung vom 1. Dezember 2026 rechtsunwirksam. Der Kündigungsschutz dauert bis zum
  Ablauf von vier Monaten nach der Entbindung, nach § 902 Abs 2 ABGB bis einschließlich 14. Februar 2027;
  am 15. Februar wäre er vorbei (`Schutzfristen.geschuetztNachEntbindungAm`). `Mutterschutz.kuendigung`
  rechnet mit denselben Monatsfristen (`Schutzfristen.volleMonateSeit`, `Schutzfristen.grenztag_stimmt`).
* **Ninas Wochengeld (`nina_wochengeld`):** Als geringfügig Beschäftigte mit Selbstversicherung bekommt sie
  12,19 Euro täglich (Betrag 2026, Kundmachung BGBl. II Nr. 263/2025), unabhängig von ihrem Verdienst. Weil
  ihr Kind fünf Tage nach dem Termin kommt, verlängert sich die Zeit vor der Geburt: 56 plus 5 Tage, der
  Geburtstag und 56 Tage danach, zusammen 118 Tage bis zum 4. Jänner 2027. Davon liegen 114 Tage im Jahr
  2026 (1 389,66 Euro); für die vier Tage ab dem 1. Jänner 2027 gilt der Betrag, der ab diesem Tag neu
  festgesetzt wird (`tageBis2026`; er ist im Modell nicht bekannt). Ohne Selbstversicherung gäbe es kein
  Wochengeld. Das einkommensabhängige Kinderbetreuungsgeld bliebe an der Untergrenze (41,14 Euro).
* **Ninas Entlassung (`nina_entlassung`):** Ihr Chef wusste nichts von der Schwangerschaft. Teilt Nina sie
  ihm binnen fünf Arbeitstagen nach der Entlassung mit, ist die Entlassung wegen Pflichtverletzung ohne
  vorherige Zustimmung des Gerichts rechtsunwirksam (§ 12; der Schutz hängt nicht von der Kenntnis ab, OGH
  RS0070716); wie bei der Kündigung (§ 10 Abs 2) gilt dafür eine Mitteilungsobliegenheit, die der OGH
  analog anwendet (RS0101984). Meldet sie sich nicht, ist die Entlassung wirksam. Bei Tätlichkeiten oder
  einer Straftat dürfte er zuerst entlassen und die Zustimmung nachträglich einholen, müsste aber
  ehebaldigst klagen (OGH RS0111954).

## Verwendete Normen

RIS, geltende Fassung am 6. Dezember 2026, CC BY 4.0. Der Wortlaut steht in den importierten Modulen:
MSchG §§ 3 (`NOR40262510`), 5 (`NOR40057689`), 10 (`NOR40178133`), 12 (`NOR40178134`), 15 (`NOR40255811`);
ASVG §§ 120 (`NOR40264344`), 162 (`NOR40262585`), 163 (`NOR40262586`), 165 (`NOR40190890`), 166
(`NOR40154278`), 19a (`NOR40088140`); KBGG §§ 6 und 24a (siehe `KBGG/Kinderbetreuungsgeld`); ABGB § 902
(`NOR12018626`).

## Nicht modelliert

* Die Berechnung des Nettos aus dem Brutto (Steuer und Sozialversicherungsbeiträge sind als 2 400 Euro
  netto angenommen), die Hundertsätze anderer Versicherungsträger als der ÖGK und die Frage, ob der
  Urlaubszuschuss in den Beobachtungszeitraum fällt (hier: ja, Juni).
* Anspruchsdauer und Betrag des Kinderbetreuungsgeldes im Einzelnen (Wahl des Modells, Dauer, Teilung mit
  dem Vater: Fall 1.1), Karenzmeldung, Karenzteilung, Kündigungsschutz bei Karenz (§ 15 Abs 4 MSchG).
* Das Wahlrecht der Entlassenen und die Mitteilungsobliegenheit (OGH RS0101984); ob Ninas Zuspätkommen
  überhaupt ein Entlassungsgrund nach § 12 Abs 2 Z 1 ist (hier nur: ohne Zustimmung nie wirksam).
* Das Wochengeld ab 2027 (den Betrag nach § 162 Abs 3b für 2027, 12,60 Euro je Tag, nennt BGBl. II Nr. 386/2026; der Fall
  rechnet nicht mit 2027).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Fall 1.13: Kaiserschnitt, Wochengeld und der Chef, der nichts wusste (§§ 3, 5, 10, 12 MSchG, §§ 162, 165, 166 ASVG) | `marlene_fristen`, `marlene_wochengeld`, `marlene_variante_frueher`, `marlene_kuendigung`, `nina_wochengeld`, `nina_entlassung`

namespace AustrianLawLean.Faelle.Wochenbett

open AustrianLawLean.MSchG
open AustrianLawLean.MSchG.Schutzfristen (Geburt)
open AustrianLawLean.ASVG.Wochengeld

/-- Marlenes Geburt: Kaiserschnitt am voraussichtlichen Termin, 14. Oktober 2026. -/
def marleneGeburt : Geburt := ⟨⟨2026, 10, 14⟩, ⟨2026, 10, 14⟩, true, 0⟩

/-- Ninas Geburt: normale Geburt am 9. November 2026, Termin 4. November. -/
def ninaGeburt : Geburt := ⟨⟨2026, 11, 4⟩, ⟨2026, 11, 9⟩, false, 0⟩

/-- Marlenes Beobachtungszeitraum: Mai bis Juli 2026 (92 Tage), netto 7 200 Euro, Urlaubszuschuss von
    einem Monatsbezug (brutto 3 000 Euro). -/
def marleneBeobachtung : Beobachtung :=
  { netto := 720000, tage := 92, sonderzahlungen := 300000, monatsbezug := 300000 }

/-- Fristen: Beginn der Achtwochenfrist 19. August 2026, Ende der Schutzfrist und des Wochengeldes am 6.
    Jänner 2027, Karenz vom 7. Jänner 2027 bis 13. August 2028, zusammen 141 Tage; das Verbot gilt am 18.
    August noch nicht, am 19. August und am 6. Jänner schon, am 7. Jänner nicht mehr. -/
theorem marlene_fristen :
    Schutzfristen.beginnAchtwochenfrist marleneGeburt = ⟨2026, 8, 19⟩ ∧
    wochengeldBeginn marleneGeburt = ⟨2026, 8, 19⟩ ∧
    wochengeldEnde marleneGeburt = ⟨2027, 1, 6⟩ ∧
    wochengeldTage marleneGeburt = 141 ∧
    Schutzfristen.karenzBeginn marleneGeburt = ⟨2027, 1, 7⟩ ∧
    Schutzfristen.karenzEnde marleneGeburt (Mutterschutz.karenzEndeLebensmonat false false) = ⟨2028, 8, 13⟩ ∧
    Schutzfristen.verbotAm marleneGeburt ⟨2026, 8, 18⟩ = false ∧
    Schutzfristen.verbotAm marleneGeburt ⟨2026, 8, 19⟩ = true ∧
    Schutzfristen.verbotAm marleneGeburt ⟨2027, 1, 6⟩ = true ∧
    Schutzfristen.verbotAm marleneGeburt ⟨2027, 1, 7⟩ = false := by
  decide +kernel

/-- Wochengeld: Zuschlag 14 Prozent, Tagessatz (720 000 plus 100 800) durch 92 gleich 8 921 Cent, in 141
    Tagen 1 257 861 Cent (12 578,61 Euro); mehr als die 8 000 Cent Nettotagesverdienst. -/
theorem marlene_wochengeld :
    zuschlag marleneBeobachtung.sonderzahlungen marleneBeobachtung.monatsbezug = 14 ∧
    tagessatzDn marleneBeobachtung = some 8921 ∧
    wochengeld .dienstnehmerin none marleneBeobachtung 0 = .tagessatz 8921 ∧
    wochengeldTage marleneGeburt * 8921 = 1257861 ∧
    720000 / 90 = 8000 ∧ 8000 < 8921 := by
  decide +kernel

/-- Kinderbetreuungsgeld: einkommensabhängig 80 Prozent von 8 921 Cent gleich 7 136 Cent; in der Zeit des
    Wochengeldes ruht es ganz (7 136 minus 8 921, nicht unter 0). -/
theorem marlene_kbg :
    KBGG.Kinderbetreuungsgeld.eaeTagesbetragCent 8921 = 7136 ∧
    KBGG.Kinderbetreuungsgeld.ausgezahltBeiWochengeld 7136 8921 = 0 := by
  decide

/-- Variante: Kaiserschnitt am 30. September, 14 Tage vor dem Termin: Verkürzung 14 Tage, nach der
    Rechtsprechung 84 plus 14 gleich 98 Tage (in Wochen 14); zusammen wieder
    141 Tage Wochengeld, davon 42 Tage vor der Geburt. -/
theorem marlene_variante_frueher :
    let g : Geburt := ⟨⟨2026, 10, 14⟩, ⟨2026, 9, 30⟩, true, 0⟩
    Schutzfristen.verkuerzungTage g = 14 ∧ Schutzfristen.tageVorEntbindung g = 42 ∧
    Mutterschutz.schutzfristNachWochen true 2 = 14 ∧
    Schutzfristen.nachTage g = 98 ∧ wochengeldTage g = 141 ∧
    Schutzfristen.endeSchutzfristNach g = ⟨2027, 1, 6⟩ := by
  decide +kernel

/-- Kündigung am 1. Dezember 2026 (ein Monat nach der Entbindung), Geburt bekannt, keine Zustimmung:
    rechtsunwirksam. Der Schutz dauert nach § 902 Abs 2 ABGB bis einschließlich 14. Februar 2027, am 15.
    Februar nicht mehr; `Mutterschutz.kuendigung` rechnet mit denselben Monatsfristen. -/
theorem marlene_kuendigung :
    Mutterschutz.kuendigung (.nachEntbindung 1) true false false = .rechtsunwirksam ∧
    Schutzfristen.volleMonateSeit ⟨2026, 10, 14⟩ ⟨2026, 12, 1⟩ = 1 ∧
    Schutzfristen.geschuetztNachEntbindungAm ⟨2026, 10, 14⟩ ⟨2027, 2, 14⟩ = true ∧
    Schutzfristen.geschuetztNachEntbindungAm ⟨2026, 10, 14⟩ ⟨2027, 2, 15⟩ = false ∧
    Schutzfristen.geschuetztNachModulAm ⟨2026, 10, 14⟩ ⟨2027, 2, 14⟩ = true ∧
    Schutzfristen.geschuetztNachModulAm ⟨2026, 10, 14⟩ ⟨2027, 2, 15⟩ = false := by
  decide +kernel

/-- Ninas Wochengeld: selbstversichert 12,19 Euro (1 219 Cent) täglich; 118 Tage insgesamt, davon 114 im
    Jahr 2026 (138 966 Cent); die Zeit vor der Geburt ist 61 Tage lang, Ende am 4. Jänner 2027. Ohne
    Selbstversicherung kein Wochengeld. Das einkommensabhängige Kinderbetreuungsgeld liegt an der Untergrenze (4 114 Cent). -/
theorem nina_wochengeld :
    wochengeldTage ninaGeburt = 118 ∧ Schutzfristen.tageVorEntbindung ninaGeburt = 61 ∧
    wochengeldEnde ninaGeburt = ⟨2027, 1, 4⟩ ∧
    wochengeld .geringfuegigSelbstversichert none { netto := 40000, tage := 91 } 0 = .tagessatz 1219 ∧
    tageBis2026 ninaGeburt = 114 ∧ tageBis2026 ninaGeburt * selbstversichertTag2026 = 138966 ∧
    wochengeld .geringfuegigOhneSelbstversicherung none { netto := 40000, tage := 91 } 0 = .keinAnspruch ∧
    KBGG.Kinderbetreuungsgeld.eaeTagesbetragCent selbstversichertTag2026 = 4114 := by
  decide +kernel

/-- Ninas Entlassung ohne Zustimmung des Gerichts, der Chef wusste nichts: rechtsunwirksam, wenn Nina die
    Schwangerschaft binnen fünf Arbeitstagen mitteilt, sonst wirksam (wie die Kündigung). Bei Tätlichkeit
    mit rechtzeitiger Klage (Annahme: `klageUnverzueglich := .ja`) wäre sie schwebend, bei offener
    Unverzüglichkeit `unverzueglichkeitOffen`, bei verspäteter Klage (`klageUnverzueglich := .nein`)
    unwirksam. -/
theorem nina_entlassung :
    Entlassungsschutz.entlassung .schwanger .pflichtverletzung { kenntnis := false } = .rechtsunwirksam ∧
    Entlassungsschutz.entlassung .schwanger .pflichtverletzung { kenntnis := false, nachgemeldet := false }
      = .wirksamOhneKenntnis ∧
    Mutterschutz.kuendigung .schwanger false false false = .wirksamOhneKenntnis ∧
    Entlassungsschutz.entlassung .schwanger .taetlichkeit { klageUnverzueglich := .ja } = .schwebend ∧
    Entlassungsschutz.entlassung .schwanger .taetlichkeit {} = .unverzueglichkeitOffen ∧
    Entlassungsschutz.entlassung .schwanger .taetlichkeit { klageUnverzueglich := .nein }
      = .rechtsunwirksam := by
  decide

end AustrianLawLean.Faelle.Wochenbett
