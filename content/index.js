// Dated newsroom content packages. Each loads once (tracked in content_imports) and only
// creates drafts in EDITORIAL_REVIEW; an editor approves before anything is published.
// The daily newsroom job adds one import line and one entry per day.
import d20261017 from './2026-10-17.sql';
import d20261017sections from './2026-10-17-sections.sql';
import d20261017guides from './2026-10-17-guides.sql';
import d20261018 from './2026-10-18.sql';
import d20261018sports from './2026-10-18-sports.sql';
import d20261018more from './2026-10-18-more.sql';
import d20261018courses from './2026-10-18-courses.sql';
import d20261018lead from './2026-10-18-lead.sql';
import d20261018long from './2026-10-18-guides-long.sql';
import d20261018opinion from './2026-10-18-opinion.sql';
import d20261018uniq from './2026-10-18-unique-images.sql';
import d20261018live1 from './2026-10-18-pats-live1.sql';
import d20261018maelection from './2026-10-18-ma-election.sql';
import d20261018missingimg from './2026-10-18-missing-images.sql';
import d20261018partnerproducts from './2026-10-18-partner-products.sql';
import d20261018partnerfix from './2026-10-18-partner-products-fix.sql';
import d20261019sectiondesc from './2026-10-19-section-descriptions.sql';
import d20261019 from './2026-10-19.sql';
import d20261019netgroups from './2026-10-19-network-groups.sql';
import d20261020 from './2026-10-20.sql';
import d20261019expand from './2026-10-19-expand-evergreen.sql';
import d20261020images from './2026-10-20-missing-images.sql';
import d20261020commerce from './2026-10-20-commerce-sync.sql';
import d20261020govrace from './2026-10-20-gov-race.sql';
import d20261020photos from './2026-10-20-partner-photos.sql';
import d20261021 from './2026-10-21.sql';
import d20261022 from './2026-10-22.sql';
import d20261022sirenis from './2026-10-22-sirenis.sql';
import d20261023 from './2026-10-23.sql';
import d20261023images from './2026-10-23-missing-images.sql';
import d20261024 from './2026-10-24.sql';
import d20261026 from './2026-10-26.sql';
import d20261027 from './2026-10-27.sql';
import d20261028 from './2026-10-28.sql';
import d20261028images from './2026-10-28-missing-images.sql';
import d20261029 from './2026-10-29.sql';
import d20261030 from './2026-10-30.sql';
import d20261031 from './2026-10-31.sql';
import d20261101 from './2026-11-01.sql';
import d20261102 from './2026-11-02.sql';
import d20261103 from './2026-11-03.sql';
import d20261104 from './2026-11-04.sql';
import d20261104photos from './2026-11-04-story-photos.sql';
import d20261104winners from './2026-11-04-front-page-winners.sql';
import d20261104results from './2026-11-04-results.sql';
import d20261105 from './2026-11-05.sql';
import d20261106 from './2026-11-06.sql';
import d20261106travel from './2026-11-06-travel-desk.sql';
import d20261107 from './2026-11-07.sql';
import d20261109brigham from './2026-11-09-brigham-strike.sql';
import d20261111 from './2026-11-11.sql';
import d20261113 from './2026-11-13.sql';
import d20261114 from './2026-11-14.sql';
import d20261114images from './2026-11-14-missing-images.sql';
import d20261114restore from './2026-11-14-restore-photos.sql';
import d20261115 from './2026-11-15.sql';
import d20261117 from './2026-11-17.sql';
import d20261117photos from './2026-11-17-sports-photos.sql';
import d20261117photos2 from './2026-11-17-sports-photos-2.sql';
import d20261118 from './2026-11-18.sql';
import d20261118frontfix from './2026-11-18-front-page-fix.sql';
import d20261118lead from './2026-11-18-front-page-lead.sql';
import d20261119ailaws from './2026-11-19-ai-laws-update.sql';
import d20261120thanksgiving from './2026-11-20-thanksgiving.sql';
import d20261124tgweather from './2026-11-24-thanksgiving-weather-mbta.sql';
import d20261121 from './2026-11-21.sql';
import d20261121cleanup from './2026-11-21-cleanup.sql';
import d20261122bdguide from './2026-11-22-boston-daily-guide.sql';
import d20261123 from './2026-11-23.sql';
import d20261123autophoto from './2026-11-23-auto-recall-photo.sql';
import d20261123uk from './2026-11-23-uk.sql';
import d20261124 from './2026-11-24.sql';
import d20261124fapage from './2026-11-24-first-amendment-page.sql';
import d20261124local from './2026-11-24-local.sql';
import d20261125 from './2026-11-25.sql';
import d20261126amazonbf from './2026-11-26-amazon-black-friday.sql';
import d20261126 from './2026-11-26.sql';
import d20261126elsayed from './2026-11-26-el-sayed-trumpcare.sql';
import d20261127 from './2026-11-27.sql';
import d20261127nvidiacol from './2026-11-27-nvidia-huang-column.sql';
import d20261127aitoys from './2026-11-27-ny-ai-toy-ban.sql';
import d20261128mitscitech from './2026-11-28-mit-science-tech.sql';
import d20261128bill21 from './2026-11-28-quebec-bill-21.sql';
import d20261128 from './2026-11-28.sql';
import d20261129pigkidney from './2026-11-29-pig-kidney-follow.sql';
import d20261129 from './2026-11-29.sql';
import d20261130 from './2026-11-30.sql';
import d20261201 from './2026-12-01.sql';
import d20261202 from './2026-12-02.sql';
import d20261203 from './2026-12-03.sql';
import d20261204 from './2026-12-04.sql';
import d20261205 from './2026-12-05.sql';
import d20261206 from './2026-12-06.sql';
import d20261207 from './2026-12-07.sql';
import d20261208 from './2026-12-08.sql';
import d20261208ukpasses from './2026-12-08-uk-passes-region.sql';
import d20261208guestbio from './2026-12-08-guest-bio-fix.sql';
import d20261209 from './2026-12-09.sql';
import d20261210 from './2026-12-10.sql';
import d20261210localguides from './2026-12-10-local-guides.sql';
import d20261211violencebill from './2026-12-11-health-worker-violence-bill.sql';
import d20261211 from './2026-12-11.sql';
import d20261211local from './2026-12-11-local.sql';
import d20261212 from './2026-12-12.sql';
import d20261212local from './2026-12-12-local.sql';
import d20261212milfordrmv from './2026-12-12-milford-rmv-column.sql';
import d20261212milfordrmvprivacy from './2026-12-12-milford-rmv-privacy.sql';
import d20261212milfordrmvreviewer from './2026-12-12-milford-rmv-reviewer.sql';
import d20261212milfordrmvlead from './2026-12-12-milford-rmv-lead.sql';
import d20261212milfordrmvreviews from './2026-12-12-milford-rmv-reviews.sql';
import d20261212milfordrmvcomplaints from './2026-12-12-milford-rmv-complaints.sql';
import d20261212milfordrmvreviewlinks from './2026-12-12-milford-rmv-review-links.sql';
import d20261212islamophobia from './2026-12-12-islamophobia-lead.sql';
import d20261213 from './2026-12-13.sql';
import d20261213local from './2026-12-13-local.sql';
import d20261213towns from './2026-12-13-towns.sql';
import d20261214 from './2026-12-14.sql';
import d20261214local from './2026-12-14-local.sql';
import d20261214towns from './2026-12-14-towns.sql';
import d20261215 from './2026-12-15.sql';
import d20261215local from './2026-12-15-local.sql';
import d20261215towns from './2026-12-15-towns.sql';
import d20261215photos from './2026-12-15-photos.sql';
import d20261216 from './2026-12-16.sql';
import d20261216local from './2026-12-16-local.sql';
import d20261216towns from './2026-12-16-towns.sql';
import d20261216townsrepeats from './2026-12-16-towns-repeats.sql';
import d20261217 from './2026-12-17.sql';
import d20261217local from './2026-12-17-local.sql';
import d20261217towns from './2026-12-17-towns.sql';
import d20261218 from './2026-12-18.sql';
import d20261218local from './2026-12-18-local.sql';
import d20261218towns from './2026-12-18-towns.sql';
import d20261219 from './2026-12-19.sql';
import d20261220bostonguide from './2026-12-20-greater-boston-guide.sql';
import d20261220 from './2026-12-20.sql';
import d20261220local from './2026-12-20-local.sql';
import d20261220towns from './2026-12-20-towns.sql';
import d20261221evening from './2026-12-21-evening.sql';
import d20261221livingguide from './2026-12-21-boston-living-guide.sql';
import d20261220removeblimburn from './2026-12-20-remove-blimburn.sql';
import d20261220distacartamazon from './2026-12-20-distacart-to-amazon.sql';
import d20261220sirenisphotos from './2026-12-20-sirenis-photos.sql';
import d20261220saltpetals from './2026-12-20-salt-and-rose-petals.sql';
import d20261220newjoiners from './2026-12-20-new-joiners.sql';
import d20261220janedoehoodie from './2026-12-20-jane-doe-hoodie.sql';
import d20261219janedoe from './2026-12-19-jane-doe.sql';
import d20261221 from './2026-12-21.sql';
import d20261221local from './2026-12-21-local.sql';
import d20261221towns from './2026-12-21-towns.sql';
import d20261221heatingphoto from './2026-12-21-heating-photo.sql';
import d20261221mergerepeats from './2026-12-21-merge-repeats.sql';
import d20261222evening from './2026-12-22-evening.sql';
import d20261222archivechippreview from './2026-12-22-archive-chip-preview.sql';
import d20261222hidefashtronix from './2026-12-22-hide-fashtronix.sql';
import d20261222 from './2026-12-22.sql';
import d20261222local from './2026-12-22-local.sql';
import d20261222towns from './2026-12-22-towns.sql';
import d20261222floodwatchphoto from './2026-12-22-flood-watch-photo.sql';
import d20261223evening from './2026-12-23-evening.sql';
import d20261223 from './2026-12-23.sql';
import d20261223local from './2026-12-23-local.sql';
import d20261223towns from './2026-12-23-towns.sql';
import d20261223closedawin from './2026-12-23-closed-awin-programs.sql';
import d20261224 from './2026-12-24.sql';
import d20261224local from './2026-12-24-local.sql';
import d20261224towns from './2026-12-24-towns.sql';
import d20261224mergerepeats from './2026-12-24-merge-repeats.sql';
import d20261224mergerepeats2 from './2026-12-24-merge-repeats-2.sql';
import d20261225evening from './2026-12-25-evening.sql';
import d20261225 from './2026-12-25.sql';
import d20261225local from './2026-12-25-local.sql';
import d20261225towns from './2026-12-25-towns.sql';
import d20261225masspikecolumn from './2026-12-25-mass-pike-column.sql';
import d20261226livefixes from './2026-12-26-live-fixes.sql';
import d20261226 from './2026-12-26.sql';
import d20261226local from './2026-12-26-local.sql';
import d20261226holdovers from './2026-12-26-holdovers.sql';
import d20261226stormdraftfixes from './2026-12-26-storm-draft-fixes.sql';
import d20261226superseded from './2026-12-26-superseded.sql';
import d20261226firstnightschedule from './2026-12-26-first-night-schedule.sql';
import d20261227masspikeevening from './2026-12-27-mass-pike-evening-photo.sql';
import d20261227masspikenodup from './2026-12-27-mass-pike-no-duplicate-photo.sql';
import d20261227masspikelive from './2026-12-27-mass-pike-live-photos.sql';
import d20261227deadphotos from './2026-12-27-dead-product-photos.sql';
import d20261227 from './2026-12-27.sql';
import d20261227local from './2026-12-27-local.sql';
import d20261227rejectcannabis from './2026-12-27-reject-cannabis.sql';
import d20261227hopkintonisgm from './2026-12-27-hopkinton-isgm.sql';
import d20261228 from './2026-12-28.sql';
import d20261228local from './2026-12-28-local.sql';
import d20261228superseded from './2026-12-28-superseded.sql';
import d20261228megaspeed from './2026-12-28-megaspeed-charges.sql';
import d20261229question1 from './2026-12-29-question-1-records.sql';
import d20261229aimenace from './2026-12-29-ai-menace-column.sql';
import d20261229aimenacephoto from './2026-12-29-ai-menace-photo.sql';
import d20261229aihacking from './2026-12-29-ai-hacking-column.sql';
import d20261230aihackingexpand from './2026-12-30-ai-hacking-expand.sql';
import d20261230aihackingdedupe from './2026-12-30-ai-hacking-dedupe-sources.sql';
import d20261229 from './2026-12-29.sql';
import d20261229local from './2026-12-29-local.sql';
import d20261230editorpicks from './2026-12-30-editor-picks.sql';
import d20261230recordscleanup from './2026-12-30-records-cleanup.sql';
import d20261230 from './2026-12-30.sql';
import d20261230local from './2026-12-30-local.sql';
import d20261230apostrophes from './2026-12-30-apostrophe-fix.sql';
import d20261231trends from './2026-12-31-trends.sql';
import d20261231missingphotos from './2026-12-31-missing-photos.sql';
import d20261231food from './2026-12-31-food.sql';
import d20261231pughupdate from './2026-12-31-pugh-update.sql';
import d20261231outages from './2026-12-31-outages.sql';
import d20261231 from './2026-12-31.sql';
import d20261231local from './2026-12-31-local.sql';
import opinionsName20270101 from './2027-01-01-opinions-name.sql';
import missingPhotos20270101 from './2027-01-01-missing-photos.sql';
import missingPhotos20270102 from './2027-01-02-missing-photos.sql';
import d20270101 from './2027-01-01.sql';
import d20270101local from './2027-01-01-local.sql';
import d20270101towns from './2027-01-01-towns.sql';
import d20270101fixes from './2027-01-01-draft-fixes.sql';

export const CONTENT_PACKAGES = [
  ['2026-10-17', d20261017],
  ['2026-10-17-sections', d20261017sections],
  ['2026-10-17-guides', d20261017guides],
  ['2026-10-18', d20261018],
  ['2026-10-18-sports', d20261018sports],
  ['2026-10-18-more', d20261018more],
  ['2026-10-18-courses', d20261018courses],
  ['2026-10-18-lead', d20261018lead],
  ['2026-10-18-guides-long', d20261018long],
  ['2026-10-18-opinion', d20261018opinion],
  ['2026-10-18-unique-images', d20261018uniq],
  ['2026-10-18-pats-live1', d20261018live1],
  ['2026-10-18-ma-election', d20261018maelection],
  ['2026-10-18-missing-images', d20261018missingimg],
  ['2026-10-18-partner-products', d20261018partnerproducts],
  ['2026-10-18-partner-products-fix', d20261018partnerfix],
  ['2026-10-19-section-descriptions', d20261019sectiondesc],
  ['2026-10-19', d20261019],
  ['2026-10-19-network-groups', d20261019netgroups],
  ['2026-10-20', d20261020],
['2026-10-19-expand-evergreen', d20261019expand],
  ['2026-10-20-missing-images', d20261020images],
  ['2026-10-20-commerce-sync', d20261020commerce],
  ['2026-10-20-gov-race', d20261020govrace],
  ['2026-10-20-partner-photos', d20261020photos],
  ['2026-10-21', d20261021],
  ['2026-10-22', d20261022],
  ['2026-10-22-sirenis', d20261022sirenis],
  ['2026-10-23', d20261023],
  ['2026-10-23-missing-images', d20261023images],
  ['2026-10-24', d20261024],
  ['2026-10-26', d20261026],
  ['2026-10-27', d20261027],
  ['2026-10-28', d20261028],
  ['2026-10-28-missing-images', d20261028images],
  ['2026-10-29', d20261029],
  ['2026-10-30', d20261030],
  ['2026-10-31', d20261031],
  ['2026-11-01', d20261101],
  ['2026-11-02', d20261102],
  ['2026-11-03', d20261103],
  ['2026-11-04', d20261104],
  ['2026-11-04-story-photos', d20261104photos],
  ['2026-11-04-front-page-winners', d20261104winners],
  ['2026-11-04-results', d20261104results],
  ['2026-11-05', d20261105],
  ['2026-11-06', d20261106],
  ['2026-11-06-travel-desk', d20261106travel],
  ['2026-11-07', d20261107],
  ['2026-11-09-brigham-strike', d20261109brigham],
  ['2026-11-11', d20261111],
  ['2026-11-13', d20261113],
  ['2026-11-14', d20261114],
  ['2026-11-14-missing-images', d20261114images],
  ['2026-11-14-restore-photos', d20261114restore],
  ['2026-11-15', d20261115],
  ['2026-11-17', d20261117],
  ['2026-11-17-sports-photos', d20261117photos],
  ['2026-11-17-sports-photos-2', d20261117photos2],
  ['2026-11-18', d20261118],
  ['2026-11-18-front-page-fix', d20261118frontfix],
  ['2026-11-18-front-page-lead', d20261118lead],
  ['2026-11-19-ai-laws-update', d20261119ailaws],
  ['2026-11-20-thanksgiving', d20261120thanksgiving],
  ['2026-11-21', d20261121],
  ['2026-11-21-cleanup', d20261121cleanup],
  ['2026-11-22-boston-daily-guide', d20261122bdguide],
  ['2026-11-23', d20261123],
  ['2026-11-23-auto-recall-photo', d20261123autophoto],
  ['2026-11-23-uk', d20261123uk],
  ['2026-11-24', d20261124],
  ['2026-11-24-first-amendment-page', d20261124fapage],
  ['2026-11-24-local', d20261124local],
  ['2026-11-25', d20261125],
  ['2026-11-26-amazon-black-friday', d20261126amazonbf],
  ['2026-11-26', d20261126],
  ['2026-11-26-el-sayed-trumpcare', d20261126elsayed],
  ['2026-11-27', d20261127],
  ['2026-11-27-nvidia-huang-column', d20261127nvidiacol],
  ['2026-11-27-ny-ai-toy-ban', d20261127aitoys],
  ['2026-11-28-mit-science-tech', d20261128mitscitech],
  ['2026-11-28-quebec-bill-21', d20261128bill21],
  ['2026-11-28', d20261128],
  ['2026-11-29-pig-kidney-follow', d20261129pigkidney],
  ['2026-11-29', d20261129],
  ['2026-11-30', d20261130],
  ['2026-12-01', d20261201],
  ['2026-12-02', d20261202],
  ['2026-12-03', d20261203],
  ['2026-12-04', d20261204],
  ['2026-12-05', d20261205],
  ['2026-12-06', d20261206],
  ['2026-12-07', d20261207],
  ['2026-12-08', d20261208],
  ['2026-12-08-uk-passes-region', d20261208ukpasses],
  ['2026-12-08-guest-bio-fix', d20261208guestbio],
  ['2026-12-09', d20261209],
  ['2026-12-10', d20261210],
  ['2026-12-10-local-guides', d20261210localguides],
  ['2026-12-11-health-worker-violence-bill', d20261211violencebill],
  ['2026-12-11', d20261211],
  ['2026-12-11-local', d20261211local],
  ['2026-12-12', d20261212],
  ['2026-12-12-local', d20261212local],
  ['2026-12-12-milford-rmv-column', d20261212milfordrmv],
  ['2026-12-12-milford-rmv-privacy', d20261212milfordrmvprivacy],
  ['2026-12-12-milford-rmv-reviewer', d20261212milfordrmvreviewer],
  ['2026-12-12-milford-rmv-lead', d20261212milfordrmvlead],
  ['2026-12-12-milford-rmv-reviews', d20261212milfordrmvreviews],
  ['2026-12-12-milford-rmv-complaints', d20261212milfordrmvcomplaints],
  ['2026-12-12-milford-rmv-review-links', d20261212milfordrmvreviewlinks],
  ['2026-12-12-islamophobia-lead', d20261212islamophobia],
  ['2026-12-13', d20261213],
  ['2026-12-13-local', d20261213local],
  ['2026-12-13-towns', d20261213towns],
  ['2026-12-14', d20261214],
  ['2026-12-14-local', d20261214local],
  ['2026-12-14-towns', d20261214towns],
  ['2026-12-15', d20261215],
  ['2026-12-15-local', d20261215local],
  ['2026-12-15-towns', d20261215towns],
  ['2026-12-15-photos', d20261215photos],
  ['2026-12-16', d20261216],
  ['2026-12-16-local', d20261216local],
  ['2026-12-16-towns', d20261216towns],
  ['2026-12-16-towns-repeats', d20261216townsrepeats],
  ['2026-12-17', d20261217],
  ['2026-12-17-local', d20261217local],
  ['2026-12-17-towns', d20261217towns],
  ['2026-12-18', d20261218],
  ['2026-12-18-local', d20261218local],
  ['2026-12-18-towns', d20261218towns],
  ['2026-12-19', d20261219],
  ['2026-12-19-jane-doe', d20261219janedoe],
  ['2026-12-20-greater-boston-guide', d20261220bostonguide],
  ['2026-12-20', d20261220],
  ['2026-12-20-local', d20261220local],
  ['2026-12-20-towns', d20261220towns],
  ['2026-12-21-evening', d20261221evening],
  ['2026-12-20-remove-blimburn', d20261220removeblimburn],
  ['2026-12-20-distacart-to-amazon', d20261220distacartamazon],
  ['2026-12-20-sirenis-photos', d20261220sirenisphotos],
  ['2026-12-20-salt-and-rose-petals', d20261220saltpetals],
  ['2026-12-20-new-joiners', d20261220newjoiners],
  ['2026-12-20-jane-doe-hoodie', d20261220janedoehoodie],
  ['2026-12-21-boston-living-guide', d20261221livingguide],
  ['2026-12-21', d20261221],
  ['2026-12-21-local', d20261221local],
  ['2026-12-21-towns', d20261221towns],
  ['2026-12-21-heating-photo', d20261221heatingphoto],
  ['2026-12-21-merge-repeats', d20261221mergerepeats],
  ['2026-12-22-evening', d20261222evening],
  ['2026-12-22-archive-chip-preview', d20261222archivechippreview],
  ['2026-12-22-hide-fashtronix', d20261222hidefashtronix],
  ['2026-12-22', d20261222],
  ['2026-12-22-local', d20261222local],
  ['2026-12-22-towns', d20261222towns],
  ['2026-12-22-flood-watch-photo', d20261222floodwatchphoto],
  ['2026-12-23-evening', d20261223evening],
  ['2026-12-23', d20261223],
  ['2026-12-23-local', d20261223local],
  ['2026-12-23-towns', d20261223towns],
  ['2026-12-23-closed-awin-programs', d20261223closedawin],
  ['2026-12-24', d20261224],
  ['2026-12-24-local', d20261224local],
  ['2026-12-24-towns', d20261224towns],
  ['2026-12-24-merge-repeats', d20261224mergerepeats],
  ['2026-12-24-merge-repeats-2', d20261224mergerepeats2],
  ['2026-12-25-evening', d20261225evening],
  ['2026-12-25', d20261225],
  ['2026-12-25-local', d20261225local],
  ['2026-12-25-towns', d20261225towns],
  ['2026-12-25-mass-pike-column', d20261225masspikecolumn],
  ['2026-12-26-live-fixes', d20261226livefixes],
  ['2026-12-26', d20261226],
  ['2026-12-26-local', d20261226local],
  ['2026-12-26-holdovers', d20261226holdovers],
  ['2026-12-26-storm-draft-fixes', d20261226stormdraftfixes],
  ['2026-12-26-superseded', d20261226superseded],
  ['2026-12-26-first-night-schedule', d20261226firstnightschedule],
  ['2026-12-27-mass-pike-evening-photo', d20261227masspikeevening],
  ['2026-12-27-mass-pike-no-duplicate-photo', d20261227masspikenodup],
  ['2026-12-27-mass-pike-live-photos', d20261227masspikelive],
  ['2026-12-27-dead-product-photos', d20261227deadphotos],
  ['2026-12-27', d20261227],
  ['2026-12-27-local', d20261227local],
  ['2026-12-27-reject-cannabis', d20261227rejectcannabis],
  ['2026-12-27-hopkinton-isgm', d20261227hopkintonisgm],
  ['2026-12-28', d20261228],
  ['2026-12-28-local', d20261228local],
  ['2026-12-28-superseded', d20261228superseded],
  ['2026-12-28-megaspeed-charges', d20261228megaspeed],
  ['2026-12-29-question-1-records', d20261229question1],
  ['2026-12-29-ai-menace-column', d20261229aimenace],
  ['2026-12-29-ai-menace-photo', d20261229aimenacephoto],
  ['2026-12-29-ai-hacking-column', d20261229aihacking],
  ['2026-12-30-ai-hacking-expand', d20261230aihackingexpand],
  ['2026-12-30-ai-hacking-dedupe-sources', d20261230aihackingdedupe],
  ['2026-12-29', d20261229],
  ['2026-12-29-local', d20261229local],
  ['2026-12-30-editor-picks', d20261230editorpicks],
  ['2026-12-30-records-cleanup', d20261230recordscleanup],
  ['2026-12-30', d20261230],
  ['2026-12-30-local', d20261230local],
  ['2026-12-30-apostrophe-fix', d20261230apostrophes],
  ['2026-12-31-trends', d20261231trends],
  ['2026-12-31-missing-photos', d20261231missingphotos],
  ['2026-12-31-food', d20261231food],
  ['2026-12-31-pugh-update', d20261231pughupdate],
  ['2026-12-31-outages', d20261231outages],
  ['2026-12-31', d20261231],
  ['2026-12-31-local', d20261231local],
  ['2027-01-01-opinions-name', opinionsName20270101],
  ['2027-01-01-missing-photos', missingPhotos20270101],
  ['2027-01-01', d20270101],
  ['2027-01-01-local', d20270101local],
  ['2027-01-01-towns', d20270101towns],
  ['2027-01-01-draft-fixes', d20270101fixes],
  ['2027-01-02-missing-photos', missingPhotos20270102],
];
