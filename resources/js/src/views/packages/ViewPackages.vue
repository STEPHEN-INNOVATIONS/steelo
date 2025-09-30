<template>
    <div class="layout-px-spacing">
        <portal to="breadcrumb">
            <ul class="navbar-nav flex-row">
                <li>
                    <div class="page-header">
                        <nav class="breadcrumb-one" aria-label="breadcrumb">
                            <ol class="breadcrumb">
                                <li class="breadcrumb-item"><a href="javascript:;">Packages</a></li>
                                <li class="breadcrumb-item active" aria-current="page"><span>View Packages</span></li>
                            </ol>
                        </nav>
                    </div>
                </li>
            </ul>
        </portal>

        <div v-if="isLoading" style="height: 80vh;" class="d-flex justify-content-center align-items-center">
            <div class="loader multi-loader mx-auto"></div>
        </div>

        <div v-else class="row layout-top-spacing">
            <div class="col-xl-12 col-lg-12 col-sm-12 layout-spacing">
                <div class="panel br-6 p-0">
                    <div class="custom-table">
                        <div class="table-header">
                            <div class="d-flex align-items-center">
                                <span>Results :</span>
                                <span class="ml-2">
                                    <b-select v-model="table_option.page_size" class="h-auto">
                                        <b-select-option value="5">5</b-select-option>
                                        <b-select-option value="10">10</b-select-option>
                                        <b-select-option value="20">20</b-select-option>
                                        <b-select-option value="50">50</b-select-option>
                                    </b-select>
                                </span>
                            </div>
                            <div class="header-search">
                                <b-input v-model="table_option.search_text" size="sm" placeholder="Search..." />
                                <div class="search-image">
                                    <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24"
                                        fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round"
                                        stroke-linejoin="round" class="feather feather-search">
                                        <circle cx="11" cy="11" r="8"></circle>
                                        <line x1="21" y1="21" x2="16.65" y2="16.65"></line>
                                    </svg>
                                </div>
                            </div>
                        </div>

                        <b-table
                            ref="basic_table"
                            responsive
                            :items="packages"
                            :fields="columns"
                            :per-page="table_option.page_size"
                            :current-page="table_option.current_page"
                            :filter="table_option.search_text"
                            sort-by="created_at"
                            :sort-desc="true"
                            :show-empty="true"
                            @filtered="on_filtered"
                            :tbody-tr-class="rowClass"
                        >
                            <template #cell(action)="row">
                                <b-button variant="primary" size="sm" @click="setModalData(
                                    row.item.id,
                                    row.item.title,
                                    row.item.price,
                                    row.item.duration,
                                    row.item.description,
                                    row.item.longdescription,
                                    row.item.image,
                                    row.item.locations,
                                    row.item.map_urls,
                                    row.item.include,
                                    row.item.nonincludes
                                )">View</b-button>
                            </template>

                            <template #cell(deleted)="row">
                                <b-button variant="danger" size="sm" @click="deletePackage(row.item.id)">Delete</b-button>
                            </template>
                        </b-table>

                        <div class="table-footer">
                            <div class="dataTables_info">Showing {{ meta.total_items ? meta.start_index + 1 : 0 }} to {{ meta.end_index + 1 }} of {{ meta.total_items }}</div>
                            <div class="paginating-container pagination-solid flex-column align-items-right">
                                <b-pagination
                                    v-model="table_option.current_page"
                                    :total-rows="table_option.total_rows"
                                    :per-page="table_option.page_size"
                                    prev-text="Prev"
                                    next-text="Next"
                                    first-text="First"
                                    last-text="Last"
                                    first-class="first"
                                    prev-class="prev"
                                    next-class="next"
                                    last-class="last"
                                    class="rounded"
                                >
                                    <template #first-text>
                                        <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" fill="none"
                                            viewBox="0 0 24 24" stroke="currentColor">
                                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
                                                d="M11 19l-7-7 7-7m8 14l-7-7 7-7" />
                                        </svg>
                                    </template>
                                    <template #prev-text>
                                        <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" fill="none"
                                            viewBox="0 0 24 24" stroke="currentColor">
                                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
                                                d="M15 19l-7-7 7-7" />
                                        </svg>
                                    </template>
                                    <template #next-text>
                                        <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" fill="none"
                                            viewBox="0 0 24 24" stroke="currentColor">
                                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
                                                d="M9 5l7 7-7 7" />
                                        </svg>
                                    </template>
                                    <template #last-text>
                                        <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" fill="none"
                                            viewBox="0 0 24 24" stroke="currentColor">
                                            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2"
                                                d="M13 5l7 7-7 7M5 5l7 7-7 7" />
                                        </svg>
                                    </template>
                                </b-pagination>
                            </div>
                        </div>

                        <!-- Modal -->
                        <b-modal id="modalView" size="lg" centered hide-footer cancel-only :title="'Package: ' + modalData.title">
                            <b-container fluid>
                                <b-row class="mb-2 text-center">
                                    <b-col cols="3">Title</b-col>
                                    <b-col><b-input v-model="modalData.title" class="form-control form-control-sm" /></b-col>
                                </b-row>
                                <b-row class="mb-2 text-center">
                                    <b-col cols="3">Price</b-col>
                                    <b-col><b-input type="number" step="0.01" v-model="modalData.price" class="form-control form-control-sm" /></b-col>
                                </b-row>
                                <b-row class="mb-2 text-center">
                                    <b-col cols="3">Duration</b-col>
                                    <b-col><b-input v-model="modalData.duration" class="form-control form-control-sm" /></b-col>
                                </b-row>
                                <b-row class="mb-2 text-center">
                                    <b-col cols="3">Description</b-col>
                                    <b-col><b-form-textarea v-model="modalData.description" rows="2" class="form-control form-control-sm" /></b-col>
                                </b-row>
                                <b-row class="mb-2 text-center">
                                  <b-col cols="3">Long Description</b-col>
                                  <b-col>
                                    <div v-for="(section, sectionIndex) in modalData.longdescription" :key="sectionIndex" class="mb-3 border p-2 rounded">
                                      <b-input 
                                        v-model="section.topic" 
                                        placeholder="Enter topic"
                                        class="mb-2"
                                      ></b-input>
                                      
                                      <div v-for="(point, pointIndex) in section.points" :key="pointIndex" class="d-flex mb-1 align-items-center">
                                        <b-form-textarea 
                                          v-model="section.points[pointIndex]" 
                                          rows="2"
                                          placeholder="Enter point"
                                          class="flex-grow-1"
                                        ></b-form-textarea>
                                        <b-button 
                                          variant="danger" 
                                          size="sm" 
                                          class="ml-2"
                                          @click="removePoint(sectionIndex, pointIndex)"
                                        >
                                          Remove Point
                                        </b-button>
                                      </div>

                                      <b-button size="sm" variant="success" @click="addPoint(sectionIndex)">Add Point</b-button>

                                      <b-button size="sm" variant="danger" class="mt-2" @click="removeTopic(sectionIndex)">Remove Topic</b-button>
                                    </div>

                                    <b-button size="sm" variant="primary" @click="addTopic">Add Topic</b-button>
                                  </b-col>
                                </b-row>

                                <b-row class="mb-2 text-center">
                                <b-col cols="3">Image</b-col>
                                <b-col>
                                <div class="mb-2">
                                <img v-if="modalData.imagePreview || modalData.image" :src="modalData.imagePreview || imageUrl(modalData.image)" alt="Package Image" class="img-fluid" width="150" />
                                </div>
                                <b-form-file
                                 v-model="modalData.imageFile"
                                  accept="image/*"
                                  @change="previewImage"
                                 class="form-control form-control-sm"
                                ></b-form-file>

                                </b-col>
                             </b-row>
                             <b-row class="mb-2 text-center">
                             <b-col cols="3">Locations</b-col>
                             <b-col>
                             <div v-for="(location, index) in modalData.locations" :key="index" class="d-flex mb-2">
                             <b-input v-model="modalData.locations[index]" class="form-control form-control-sm" placeholder="Enter location"></b-input>
                            <b-button variant="danger" size="sm" @click="removeLocation(index)" class="ml-2">Remove</b-button>
                            </div>
                             <b-button variant="success" size="sm" @click="addLocation">Add Location</b-button>
                            </b-col>
                            </b-row>
                            
                          <b-row class="mb-2 text-center">
                            <b-col cols="3">Map URLs</b-col>
                            <b-col>
                            <div v-for="(url, index) in modalData.map_urls" :key="index" class="d-flex mb-2">
                            <b-input v-model="modalData.map_urls[index]" class="form-control form-control-sm" placeholder="Enter map URL"></b-input>
                            <b-button variant="danger" size="sm" @click="removeMapUrl(index)" class="ml-2">Remove</b-button>
                           </div>
                           <b-button variant="success" size="sm" @click="addMapUrl">Add Map URL</b-button>
                            </b-col>
                          </b-row>

                     <b-row class="mb-2 text-center">
                        <b-col cols="3">Includes</b-col>
                           <b-col>
                          <div v-for="(include, index) in modalData.includes" :key="index" class="d-flex mb-2">
                            <b-input v-model="modalData.includes[index]" class="form-control form-control-sm" placeholder="Enter included item"></b-input>
                            <b-button variant="danger" size="sm" @click="removeInclude(index)" class="ml-2">Remove</b-button>
                          </div>
                            <b-button variant="success" size="sm" @click="addInclude">Add Include</b-button>
                        </b-col>
                      </b-row>
                      
                      <b-row class="mb-2 text-center">
  <b-col cols="3">Non-Includes</b-col>
  <b-col>
    <div v-for="(nonincludes, index) in modalData.nonincludes" :key="index" class="d-flex mb-2">
      <b-input
        v-model="modalData.nonincludes[index]"
        class="form-control form-control-sm"
        placeholder="Enter non-included item"
      ></b-input>
      <b-button variant="danger" size="sm" class="ml-2" @click="removeNonInclude(index)">Remove</b-button>
    </div>
    <b-button variant="success" size="sm" @click="addNonInclude">Add Non-Include</b-button>
  </b-col>
</b-row>



                            </b-container>

                            <div class="d-flex justify-content-end flex-row">
                                <b-button variant="outline-info" class="custom-dropdown my-3 mx-1" @click="updatePackage">Update</b-button>
                                <b-button variant="outline-warning" class="my-3 mx-1" @click="$bvModal.hide('modalView')">Cancel</b-button>
                            </div>
                        </b-modal>
                    </div>
                </div>
            </div>
        </div>
    </div>
</template>
<script>
import axios from 'axios';

export default {
  name: 'ViewPackages',
  data() {
    return {
      isLoading: true,
      packages: [],
      columns: [
        { key: 'id', label: 'ID', sortable: true },
        { key: 'title', label: 'Title', sortable: true },
        { key: 'price', label: 'Price', sortable: true },
        { key: 'duration', label: 'Duration', sortable: true },
        { key: 'description', label: 'Description' },
        { key: 'created_at', label: 'Created At', sortable: true },
        { key: 'action', label: 'Action' },
        { key: 'deleted', label: 'Delete' },
      ],
      table_option: {
        page_size: 10,
        current_page: 1,
        total_rows: 0,
        search_text: '',
      },
      meta: {
        start_index: 0,
        end_index: 0,
        total_items: 0,
      },
      modalData: {
        id: null,
        title: '',
        price: '',
        duration: '',
        description: '',
        longdescription: [],
        image: '',
        imageFile: null,
        imagePreview: '',
        locations: [] ,
        map_urls: [] ,
        includes: [],
        nonincludes: [] 
      }
    };
  },
  created() {
    this.fetchPackages();
  },
  methods: {
    addTopic() {
  this.modalData.longdescription.push({ topic: '', points: [''] });
},

removeTopic(index) {
  this.modalData.longdescription.splice(index, 1);
},

addPoint(topicIndex) {
  this.modalData.longdescription[topicIndex].points.push('');
},

removePoint(topicIndex, pointIndex) {
  this.modalData.longdescription[topicIndex].points.splice(pointIndex, 1);
},

    addNonInclude() {
  this.modalData.nonincludes.push('');
},
removeNonInclude(index) {
  this.modalData.nonincludes.splice(index, 1);
},
addInclude() {
  this.modalData.includes.push('');
},
removeInclude(index) {
  this.modalData.includes.splice(index, 1);
}
,
    addMapUrl() {
  this.modalData.map_urls.push('');
},
removeMapUrl(index) {
  this.modalData.map_urls.splice(index, 1);
},
    addLocation() {
    this.modalData.locations.push('');
  },

  removeLocation(index) {
    this.modalData.locations.splice(index, 1);
  },
    imageUrl(imagePath) 
    {
        return `/storage/${imagePath}`;

    },
    previewImage(event) {
    const file = event.target.files[0];
    if (file) {
    this.modalData.imageFile = file;
    this.modalData.imagePreview = URL.createObjectURL(file);
    }
    },


    async fetchPackages() {
      this.isLoading = true;
      
      try {
        const response = await axios.get('/admin/packages');
        this.packages = response.data;
        this.table_option.total_rows = response.data.length;
        this.meta.total_items = response.data.length;
        this.updateMeta();
      } catch (error) {
        console.error('Error fetching packages:', error);
      } finally {
        this.isLoading = false;
      }
    },

    on_filtered(filteredItems) {
      this.table_option.total_rows = filteredItems.length;
      this.meta.total_items = filteredItems.length;
      this.updateMeta();
    },

    updateMeta() {
      const start = (this.table_option.current_page - 1) * this.table_option.page_size;
      const end = start + this.table_option.page_size - 1;
      this.meta.start_index = start;
      this.meta.end_index = Math.min(end, this.meta.total_items - 1);
    },

    setModalData(id, title, price, duration, description, longdescription, image, locations = [], map_urls = '',includes = [], nonincludes = []) {

  this.modalData = {
    id,
    title,
    price,
    duration,
    description,
    longdescription: (() => {
  try {
    return typeof longdescription === 'string' ? JSON.parse(longdescription) : (longdescription || []);
  } catch (e) {
    console.error("Invalid longdescription JSON:", e);
    return [];
  }
})(),

    image,
    imageFile: null,
    imagePreview: '',
    locations: Array.isArray(locations) ? locations : [],
    map_urls: typeof map_urls === 'string' ? map_urls.split(',') : [],
    includes: typeof includes === 'string' ? includes.split(',').map(item => item.trim()).filter(item => item) : [],
    nonincludes: typeof nonincludes === 'string' ? nonincludes.split(',').map(item => item.trim()).filter(item => item) : []
  };

  this.$bvModal.show('modalView');
},


async updatePackage() {
  this.isLoading = true;

  const formData = new FormData();
  formData.append('title', this.modalData.title);
  formData.append('price', this.modalData.price);
  formData.append('duration', this.modalData.duration);
  formData.append('description', this.modalData.description);

  // Normalize longdescription here
  const normalizedLongDescription = this.modalData.longdescription.map(section => {
    const flatPoints = section.points
      .map(point => point.split('\n'))
      .flat()
      .map(p => p.trim())
      .filter(p => p.length > 0);

    return {
      topic: section.topic,
      points: flatPoints
    };
  });

  formData.append('longdescription', JSON.stringify(normalizedLongDescription));

  formData.append('locations', JSON.stringify(this.modalData.locations));
  formData.append('include', JSON.stringify(this.modalData.includes));
  formData.append('nonincludes', JSON.stringify(this.modalData.nonincludes));

  if (this.modalData.imageFile) {
    formData.append('image', this.modalData.imageFile);
  }

  formData.append('map_urls', this.modalData.map_urls.join(','));

  formData.append('locations', JSON.stringify(this.modalData.locations));
  formData.append('include', JSON.stringify(this.modalData.includes));
  formData.append('nonincludes', JSON.stringify(this.modalData.nonincludes));

  if (this.modalData.imageFile) {
    formData.append('image', this.modalData.imageFile);
  }

  formData.append('map_urls', this.modalData.map_urls.join(','));

  // ...rest of your update logic


  try {
    const response = await axios.post(`/admin/packages/${this.modalData.id}`, formData, {
      headers: { 'Content-Type': 'multipart/form-data' },
      params: { _method: 'PUT' }
    });

    if (response.status === 200) {
      this.$bvModal.hide('modalView');
      this.fetchPackages();
      Swal.fire({
        icon: 'success',
        title: 'Success',
        text: 'Package updated successfully!',
        timer: 2000,
        showConfirmButton: false
      });
    }
  } catch (error) {
    console.error('Update failed:', error);
    Swal.fire({
      icon: 'error',
      title: 'Error',
      text: 'Failed to update package.',
      timer: 2000,
      showConfirmButton: false
    });
  } finally {
    this.isLoading = false;
  }
}
,

async deletePackage(id) {
  if (confirm('Are you sure you want to delete this package?')) {
    try {
      await axios.delete(`/admin/packages/${id}`);
      this.fetchPackages();

      this.$bvToast.toast('Package deleted successfully.', {
        title: 'Deleted',
        variant: 'success',
        solid: true,
        autoHideDelay: 3000,
      });
    } catch (error) {
      console.error('Error deleting package:', error);
      this.$bvToast.toast('Failed to delete package.', {
        title: 'Error',
        variant: 'danger',
        solid: true,
        autoHideDelay: 3000,
      });
    }
}
   },

    rowClass(item, type) {
      if (!item) return '';
      return item.deleted_at ? 'table-danger' : '';
    }
  },
  watch: {
    'table_option.current_page'() {
      this.updateMeta();
    },
    'table_option.page_size'() {
      this.updateMeta();
    }
  }
};
</script>
