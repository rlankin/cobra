import { v1Api } from '#lib/api/v1.ts';
import type { PageLoad } from './$types';

export const load: PageLoad = async ({ params, fetch }) => {
	return {
		staff: await v1Api.loadStaff(parseInt(params.tournamentId), fetch)
	};
};
