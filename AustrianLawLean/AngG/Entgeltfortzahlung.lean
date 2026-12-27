import AustrianLawLean.EFZG.Krankenstand

/-!
# Angestellte im Krankenstand: Entgeltfortzahlung und Kündigung (§§ 8, 9 AngG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026. Angestelltengesetz (AngG, Gesetzesnummer `10008069`) Art. 1 § 8 (`NOR40216910`),
Art. 1 § 9 (`NOR40198598`). Gegenstück für Arbeiter: `EFZG.Krankenstand`.

Zitate:
* **§ 8 Abs 1 AngG:** „Ist ein Angestellter nach Antritt des Dienstverhältnisses durch Krankheit
  oder Unglücksfall an der Leistung seiner Dienste verhindert, ohne dass er die Verhinderung
  vorsätzlich oder durch grobe Fahrlässigkeit herbeigeführt hat, so behält er seinen Anspruch auf das
  Entgelt bis zur Dauer von sechs Wochen. Der Anspruch auf das Entgelt beträgt, wenn das
  Dienstverhältnis ein Jahr gedauert hat, jedenfalls acht Wochen; es erhöht sich auf die Dauer von
  zehn Wochen, wenn es fünfzehn Jahre, und auf zwölf Wochen, wenn es fünfundzwanzig Jahre
  ununterbrochen gedauert hat. Durch je weitere vier Wochen behält der Angestellte den Anspruch auf
  das halbe Entgelt.“
* **§ 8 Abs 2 AngG:** „Bei wiederholter Dienstverhinderung durch Krankheit (Unglücksfall) innerhalb
  eines Arbeitsjahres besteht ein Anspruch auf Fortzahlung des Entgelts nur insoweit, als die Dauer
  des Anspruches gemäß Abs. 1 noch nicht erschöpft ist.“
* **§ 8 Abs 2a Satz 1 und 2 AngG:** „Wird ein Angestellter durch Arbeitsunfall oder Berufskrankheit
  im Sinne der Vorschriften über die gesetzliche Unfallversicherung an der Leistung seiner Arbeit
  verhindert, ohne dass er die Verhinderung vorsätzlich oder durch grobe Fahrlässigkeit herbeigeführt
  hat, so behält er seinen Anspruch auf das Entgelt ohne Rücksicht auf andere Zeiten einer
  Dienstverhinderung bis zur Dauer von acht Wochen. Der Anspruch auf das Entgelt erhöht sich auf die
  Dauer von zehn Wochen, wenn das Dienstverhältnis 15 Jahre ununterbrochen gedauert hat.“
* **§ 8 Abs 3 AngG:** „Der Angestellte behält ferner den Anspruch auf das Entgelt, wenn er durch
  andere wichtige, seine Person betreffende Gründe ohne sein Verschulden während einer
  verhältnismäßig kurzen Zeit an der Leistung seiner Dienste verhindert wird.“
* **§ 8 Abs 4 Satz 1 bis 5 AngG:** „Weibliche Angestellte behalten den Anspruch auf das Entgelt
  während sechs Wochen nach ihrer Niederkunft. Erkranken sie, so gelten vom Zeitpunkt der Niederkunft
  die Bestimmungen des Abs. 1. Die Ansprüche nach dem ersten und zweiten Satz bestehen nicht für
  Zeiten, während derer ein Anspruch auf Wochengeld oder Krankengeld nach dem Allgemeinen
  Sozialversicherungsgesetz, BGBl. Nr. 189/1955 besteht. Ebenso bestehen diese Ansprüche nicht, wenn
  sich die Angestellte vor dem Beschäftigungsverbot nach § 3 Abs. 1 oder Abs. 3 des Mutterschutzgesetzes
  1979 (MSchG), BGBl. Nr. 221/1979, in einer Karenz nach dem MSchG oder einer mit dem Dienstgeber zur
  Kinderbetreuung vereinbarten Karenz befindet. Ein Anspruch auf einen Zuschuss des Dienstgebers zum
  Krankengeld wird hierdurch nicht berührt.“
* **§ 8 Abs 7 AngG:** „Beträge, die der Angestellte für die Zeit der Verhinderung auf Grund einer
  öffentlich-rechtlichen Versicherung bezieht, dürfen auf die Geldbezüge nicht angerechnet werden.“
* **§ 9 Abs 1 AngG:** „Wird der Angestellte während einer Dienstverhinderung gemäß § 8 Abs. 1 bis 2a
  gekündigt, ohne wichtigen Grund vorzeitig entlassen oder trifft den Dienstgeber ein Verschulden an
  dem vorzeitigen Austritt des Angestellten, so bleibt der Anspruch auf Fortzahlung des Entgelts für
  die nach diesem Bundesgesetz vorgesehene Dauer bestehen, wenngleich das Dienstverhältnis früher
  endet. Der Anspruch auf Entgeltfortzahlung bleibt auch bestehen, wenn das Dienstverhältnis
  während einer Dienstverhinderung gemäß § 8 Abs. 1 bis 2a oder im Hinblick auf eine
  Dienstverhinderung gemäß § 8 Abs. 1 bis 2a einvernehmlich beendet wird.“
* **§ 9 Abs 2 AngG:** „Weibliche Angestellte dürfen wegen der durch ihre Schwangerschaft (§ 8,
  Absatz 5) oder ihre Niederkunft verursachten Dienstverhinderung nicht entlassen werden. Wird das
  Dienstverhältnis vom Dienstgeber innerhalb sechs Wochen vor oder innerhalb sechs Wochen nach der
  Niederkunft gekündigt, so endigt es in keinem Falle vor Ablauf von acht Wochen nach der
  Niederkunft.“
* **§ 9 Abs 3 AngG:** „Die Ansprüche des Angestellten auf Fortbezug des Entgeltes (§ 8) erlöschen mit
  der Beendigung des Dienstverhältnisses, wenn dieses infolge Ablaufes der Zeit, für die es
  eingegangen wurde, oder infolge einer früheren Kündigung aufgelöst wird. Das gleiche gilt, wenn
  der Angestellte aus einem anderen Grunde als wegen der durch Erkrankung oder Unglücksfall
  verursachten Dienstverhinderung entlassen wird.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt (Review 6. 12. 2026): OGH zu § 9 AngG. Die Rechtssätze zu § 5 EFZG gelten wortgleich für
§ 9 AngG, soweit ihn der Rechtssatz nennt: RS0126339 (siehe `EFZG/Krankenstand.lean`, mit Norm
§ 9 AngG verzeichnet): Endet das Arbeitsverhältnis vor Beginn des neuen Arbeitsjahres, gibt die
Kündigung während des Krankenstands keine Grundlage für einen neuen Anspruch. Der Wortlaut von § 9
sagt das nicht; das Modell zählt nur einen Anspruch und bildet weder das noch RS0111429 ab (neuer
Anspruch im nächsten Arbeitsjahr bei fortdauernder Krankheit, `EFZG.Krankenstand.krankheitImNeuenArbeitsjahr`).

## Befunde

* **Angleichung 2018 ist vollzogen (`angleichung_krankheit`, `angleichung_unfall`):** Die Dauer des
  Anspruchs ist für Angestellte (§ 8 AngG) und Arbeiter (§ 2 EFZG) heute für alle Dienstjahre
  gleich, bei Krankheit wie bei Arbeitsunfall. Verschieden ist nur der Wortlaut (Abs 1 AngG: „ein
  Jahr gedauert“ gegen „ununterbrochen gedauert“ im EFZG).
* **Kündigung im Krankenstand (`kuendigung_im_krankenstand_bleibt_angg`):** Für Angestellte bleibt der
  Anspruch bei Kündigung während der Krankheit, unberechtigter Entlassung, Austritt mit Verschulden
  des Dienstgebers und einvernehmlicher Beendigung bestehen. Das ist dasselbe Ergebnis wie nach § 5
  EFZG (`angg_bleibt_wo_efzg_bleibt`).
* **§ 9 AngG sagt mehr als § 5 EFZG (`angg_sagt_mehr_als_efzg`):** Eine Kündigung *vor* dem
  Krankenstand, Zeitablauf und eine Entlassung aus anderem Grund beenden den Anspruch mit dem
  Dienstverhältnis (§ 9 Abs 3). Das EFZG regelt diese Fälle in § 5 nicht ausdrücklich. Die beiden
  Paragraphen widersprechen sich nie (`angg_widerspricht_efzg_nie`).
* **Schwangerschaft (`mutterschutz_ende_nie_frueher`):** Wird eine Angestellte im Zeitfenster sechs
  Wochen vor bis sechs Wochen nach der Niederkunft gekündigt, endet das Dienstverhältnis nie vor
  der achten Woche nach der Niederkunft; außerhalb des Fensters bleibt das Ende unverändert.

**Annahmen:** Wie in `EFZG.Krankenstand` (auch: nur ein Arbeitsjahr, siehe dort die Spannung zu
RS0111429). Wochen vor der Niederkunft sind negative Zahlen.

## Nicht modelliert

* Anzeige- und Nachweispflicht (§ 8 Abs 8; entspricht § 4 EFZG), Umstellung auf das Kalenderjahr
  (§ 8 Abs 9), freiwillige Katastrophenhelfer (§ 8 Abs 3a), Stillpausen und Arbeitseinstellung vor
  der Niederkunft (§ 8 Abs 5 und 6), Ablaufhemmung (§ 9a).
* Das Anrechnungsverbot des § 8 Abs 7 (Krankengeld und andere Versicherungsleistungen dürfen nicht
  auf das Entgelt angerechnet werden): zitiert, aber nicht ausgerechnet. Ob der Anspruch nach § 8
  Abs 4 wegen Wochengeld ruht, ist ein Parameter.
* Der Zuschuss des Dienstgebers zum Krankengeld (§ 8 Abs 4 Satz 5) und das Zusammenspiel mit
  dem Kündigungs- und Entlassungsschutz nach MSchG (§§ 10, 12; siehe `MSchG/Mutterschutz.lean`):
  § 9 Abs 2 gilt daneben, ein Vergleich der beiden ist hier nicht geführt.
* Der Entlassungsschutz nach § 9 Abs 2 Satz 1 und was „wegen“ der Schwangerschaft heißt.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 8, 9 AngG | `angleichung_krankheit`, `angg_widerspricht_efzg_nie`, `angg_sagt_mehr_als_efzg`, `mutterschutz_ende_nie_frueher`

namespace AustrianLawLean.AngG.Entgeltfortzahlung

open EFZG.Krankenstand

/-- Wochen mit vollem Entgelt bei Krankheit oder Unglücksfall nach § 8 Abs 1 AngG: sechs Wochen,
    acht Wochen nach einem Jahr, zehn nach 15 und zwölf nach 25 Jahren.
    @key 10008069/art1p8/abs1/satz1, 10008069/art1p8/abs1/satz2 -/
def volleWochenKrankheit (dienstjahre : Nat) : Nat :=
  if 25 ≤ dienstjahre then 12
  else if 15 ≤ dienstjahre then 10
  else if 1 ≤ dienstjahre then 8
  else 6

/-- Wochen mit vollem Entgelt bei Arbeitsunfall oder Berufskrankheit nach § 8 Abs 2a AngG:
    acht Wochen, zehn Wochen nach 15 Jahren.
    @key 10008069/art1p8/abs2a/satz1, 10008069/art1p8/abs2a/satz2 -/
def volleWochenUnfall (dienstjahre : Nat) : Nat :=
  if 15 ≤ dienstjahre then 10 else 8

/-- Befund: Die Dauer nach § 8 Abs 1 AngG ist für alle Dienstjahre gleich der Dauer nach § 2 Abs 1
    EFZG. -/
theorem angleichung_krankheit (dj : Nat) :
    volleWochenKrankheit dj = EFZG.Krankenstand.volleWochenKrankheit dj := by
  unfold volleWochenKrankheit EFZG.Krankenstand.volleWochenKrankheit
  rfl

/-- Befund: Die Dauer nach § 8 Abs 2a AngG ist für alle Dienstjahre gleich der Dauer nach § 2 Abs 5
    EFZG. -/
theorem angleichung_unfall (dj : Nat) :
    volleWochenUnfall dj = EFZG.Krankenstand.volleWochenUnfall dj := by
  unfold volleWochenUnfall EFZG.Krankenstand.volleWochenUnfall
  rfl

/-- § 8 Abs 3: Anspruch auf das Entgelt bei anderen wichtigen, die Person betreffenden Gründen,
    wenn sie ohne Verschulden und nur eine verhältnismäßig kurze Zeit hindern. „Verhältnismäßig
    kurz“ und „wichtiger Grund“ entscheidet der Aufrufer (unbestimmte Rechtsbegriffe).
    @key 10008069/art1p8/abs3 -/
def persoenlicherGrundEntgelt (wichtigerGrund ohneVerschulden verhaeltnismaessigKurz : Bool) : Bool :=
  wichtigerGrund && ohneVerschulden && verhaeltnismaessigKurz

/-- § 8 Abs 4 Satz 1 bis 3: Wochen mit Entgelt nach der Niederkunft. Sechs Wochen, außer es besteht
    in dieser Zeit Anspruch auf Wochengeld oder Krankengeld (Satz 3) oder die Angestellte war vor
    dem Beschäftigungsverbot in Karenz (Satz 4); dann null.
    @key 10008069/art1p8/abs4 -/
def wochenMitEntgeltNachNiederkunft (wochengeldOderKrankengeld karenzVorher : Bool) : Nat :=
  if wochengeldOderKrankengeld || karenzVorher then 0 else 6

/-- § 9 AngG: Was mit dem Anspruch bei Ende des Dienstverhältnisses geschieht. Abs 1: bleibt bei
    Kündigung während der Verhinderung, unberechtigter Entlassung, Verschulden des Dienstgebers
    am Austritt und einvernehmlicher Beendigung während oder im Hinblick auf die Verhinderung.
    Abs 3: erlischt bei Zeitablauf, früherer Kündigung und Entlassung aus anderem Grund.
    @key 10008069/art1p9/abs1, 10008069/art1p9/abs3 -/
def fortzahlungNachAngG : Beendigung → Fortzahlung
  | .kuendigungDurchArbeitgeber true => .bleibtBestehen
  | .entlassungOhneWichtigenGrund => .bleibtBestehen
  | .austrittMitVerschuldenDesArbeitgebers => .bleibtBestehen
  | .einvernehmlich true => .bleibtBestehen
  | .kuendigungDurchArbeitgeber false => .erlischtMitEnde
  | .zeitablauf => .erlischtMitEnde
  | .entlassungMitWichtigemGrund => .erlischtMitEnde
  | _ => .nichtGeregelt

/-- § 9 Abs 2 Satz 2: Ende des Dienstverhältnisses in Wochen nach der Niederkunft. `regulaeresEnde`
    ist das Ende ohne diese Regel, `kuendigung` der Zeitpunkt der Kündigung durch den Dienstgeber
    (beides in Wochen nach der Niederkunft, vor der Niederkunft negativ). Fällt die Kündigung in das
    Fenster von sechs Wochen vor bis sechs Wochen nach der Niederkunft, endet es nie vor Woche 8.
    @key 10008069/art1p9/abs2/satz2 -/
def endeNachNiederkunft (regulaeresEnde kuendigung : Int) : Int :=
  if -6 ≤ kuendigung && kuendigung ≤ 6 then max regulaeresEnde 8 else regulaeresEnde

/-- Beispiele: alle Ausgänge von § 9, die Niederkunft und der Entgeltanspruch. -/
example :
    fortzahlungNachAngG (.kuendigungDurchArbeitgeber true) = .bleibtBestehen ∧
    fortzahlungNachAngG (.kuendigungDurchArbeitgeber false) = .erlischtMitEnde ∧
    fortzahlungNachAngG .kuendigungDurchArbeitnehmer = .nichtGeregelt ∧
    persoenlicherGrundEntgelt true true true = true ∧
    persoenlicherGrundEntgelt true true false = false ∧
    wochenMitEntgeltNachNiederkunft false false = 6 ∧
    wochenMitEntgeltNachNiederkunft true false = 0 ∧
    endeNachNiederkunft 3 (-2) = 8 ∧ endeNachNiederkunft 3 10 = 3 ∧
    endeNachNiederkunft 12 0 = 12 := by
  decide

/-- Befund: Für Angestellte bleibt der Anspruch bei Kündigung im Krankenstand, unberechtigter
    Entlassung, Verschulden des Dienstgebers am Austritt und einvernehmlicher Beendigung bestehen. -/
theorem kuendigung_im_krankenstand_bleibt_angg :
    fortzahlungNachAngG (.kuendigungDurchArbeitgeber true) = .bleibtBestehen ∧
    fortzahlungNachAngG .entlassungOhneWichtigenGrund = .bleibtBestehen ∧
    fortzahlungNachAngG .austrittMitVerschuldenDesArbeitgebers = .bleibtBestehen ∧
    fortzahlungNachAngG (.einvernehmlich true) = .bleibtBestehen := by
  decide

/-- Befund: Wo § 5 EFZG den Anspruch erhält, erhält ihn auch § 9 AngG. -/
theorem angg_bleibt_wo_efzg_bleibt (b : Beendigung)
    (h : fortzahlungNachEfzg b = .bleibtBestehen) : fortzahlungNachAngG b = .bleibtBestehen := by
  cases b <;> (try rename_i x; cases x) <;> simp_all [fortzahlungNachEfzg, fortzahlungNachAngG]

/-- Befund: § 9 AngG und § 5 EFZG widersprechen sich nie: Das EFZG sagt nie „erlischt“, und wo es
    „bleibt“ sagt, sagt § 9 das auch. -/
theorem angg_widerspricht_efzg_nie (b : Beendigung) :
    ¬ (fortzahlungNachEfzg b = .bleibtBestehen ∧ fortzahlungNachAngG b = .erlischtMitEnde) := by
  intro ⟨h1, h2⟩
  have := angg_bleibt_wo_efzg_bleibt b h1
  rw [this] at h2
  cases h2

/-- Befund: § 9 Abs 3 AngG sagt mehr als § 5 EFZG: Bei einer Kündigung vor dem Krankenstand, bei
    Zeitablauf und bei Entlassung mit wichtigem Grund erlischt der Anspruch ausdrücklich, das EFZG
    schweigt. -/
theorem angg_sagt_mehr_als_efzg :
    fortzahlungNachEfzg (.kuendigungDurchArbeitgeber false) = .nichtGeregelt ∧
    fortzahlungNachAngG (.kuendigungDurchArbeitgeber false) = .erlischtMitEnde ∧
    fortzahlungNachEfzg .zeitablauf = .nichtGeregelt ∧
    fortzahlungNachAngG .zeitablauf = .erlischtMitEnde ∧
    fortzahlungNachEfzg .entlassungMitWichtigemGrund = .nichtGeregelt ∧
    fortzahlungNachAngG .entlassungMitWichtigemGrund = .erlischtMitEnde := by
  decide

/-- Befund (§ 9 Abs 2 Satz 2): Fällt die Kündigung in das Fenster um die Niederkunft, endet das
    Dienstverhältnis nie vor Woche 8; außerhalb des Fensters bleibt das Ende unverändert; und es
    wird nie früher als ohne die Regel. -/
theorem mutterschutz_ende_nie_frueher (regulaer kuendigung : Int) :
    regulaer ≤ endeNachNiederkunft regulaer kuendigung ∧
    (-6 ≤ kuendigung → kuendigung ≤ 6 → 8 ≤ endeNachNiederkunft regulaer kuendigung) ∧
    ((kuendigung < -6 ∨ 6 < kuendigung) → endeNachNiederkunft regulaer kuendigung = regulaer) := by
  unfold endeNachNiederkunft
  refine ⟨?_, ?_, ?_⟩
  · split <;> simp_all <;> omega
  · intro h1 h2
    simp [h1, h2]
    omega
  · intro h
    have h1 : ¬ (-6 ≤ kuendigung ∧ kuendigung ≤ 6) := by omega
    simp [h1]

end AustrianLawLean.AngG.Entgeltfortzahlung
